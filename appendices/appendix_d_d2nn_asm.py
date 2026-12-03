# =============================================================================
# ACADEMIC VERIFICATION & REPRODUCIBILITY NOTICE
# =============================================================================
# This wave-optics simulation script (Appendix D) is provided strictly for
# academic verification, peer review, and numerical reproducibility of the
# HyperSphere OpenSpec paper.
#
# It is NOT licensed under Apache 2.0 for commercial hardware fabrication or
# exploitation. The underlying physical optical D2NN architecture and methods
# are subject to UA Patent Application No. a202607325 (filed December 2, 2026).
# See LICENSE and NOTICE in the repository root for full terms.
# =============================================================================

import torch
import torch.nn as nn
import numpy as np

class MergingQuasiBICMetasurfaceAlN(nn.Module):
    """
    Nonlinear metasurface based on Merging Quasi-BICs in single-crystal AlN
    under biaxial compressive strain (eps_xx = -0.45%), suppressing interband
    two-photon absorption (beta_TPA_interband ~ 0.00 cm/GW).
    Includes saturable absorption of micro-island MoS2 passivated with hBN (2-3 nm)
    and causal TCMT Fourier-Q detuning for spectral/polarization-orthogonal control
    (assuming either orthogonal polarizations on a C4v-degenerate square lattice with
    cross-Kerr scaling absorbed into n2_eff, or a dual-resonant quasi-BIC mode).
    """
    def __init__(self, n_pix=2048, pitch=0.20e-6, wavelength=405e-9, n_medium=2.2,
                 n_aln=2.19, alpha_0=4.0e7, i_sat=5.0e9, q0=2500.0, d_absorber=1.0e-9,
                 gamma_conf=0.0673, max_angle_deg=6.0, c6=0.032):
        super().__init__()
        self.wavelength = wavelength
        self.k0 = 2.0 * np.pi / wavelength
        self.n_med = n_medium
        self.n_aln = n_aln
        self.k_med = self.k0 * n_medium
        self.alpha_0 = alpha_0
        self.i_sat = i_sat
        self.q0 = q0
        self.f_enh = 2.0 * q0 / np.pi
        self.gamma_conf = gamma_conf
        self.xi_res = self.f_enh * gamma_conf
        self.d = d_absorber
        self.theta_max = np.deg2rad(max_angle_deg)
        self.n2_eff = -8.0e-16  # Effective resonant modal Kerr coefficient (m^2/W)

        c_light = 299792458.0
        eps_0 = 8.854187817e-12
        self.field_to_intensity = 0.5 * c_light * eps_0 * n_medium

        fx = torch.fft.fftfreq(n_pix, d=pitch)
        fy = torch.fft.fftfreq(n_pix, d=pitch)
        FX, FY = torch.meshgrid(fx, fy, indexing='ij')
        k_perp = torch.sqrt((2.0 * np.pi * FX)**2 + (2.0 * np.pi * FY)**2)

        prop_cone = k_perp <= self.k_med
        theta = torch.asin(torch.clamp(k_perp / self.k_med, max=0.9999))
        q_profile = self.q0 / (1.0 + c6 * (theta / self.theta_max)**6)
        h_bic = torch.where(prop_cone, torch.sqrt(q_profile / self.q0), torch.zeros_like(q_profile))
        self.register_buffer("H_BIC", h_bic)
        self.register_buffer("Q_PROFILE", q_profile)
        self.register_buffer("APERTURE_CONE_MASK", prop_cone & (theta <= self.theta_max))

    def _cavity_intensity(self, u):
        u_cav = torch.fft.ifft2(torch.fft.fft2(u) * self.H_BIC)
        return (torch.abs(u_cav) ** 2) * self.field_to_intensity * self.f_enh

    def transmittance(self, u_sig, u_ctrl=None):
        # Evaluate modal Q_eff strictly in Fourier space where Q_PROFILE(kx, ky) resides
        spec_pow = torch.abs(torch.fft.fft2(u_sig)) ** 2
        q_eff = (spec_pow * self.Q_PROFILE).sum() / (spec_pow.sum() + 1e-30)

        i_cav = self._cavity_intensity(u_sig)
        if u_ctrl is not None:
            i_cav = i_cav + self._cavity_intensity(u_ctrl)
        alpha_eff = self.alpha_0 / (1.0 + i_cav / self.i_sat)
        delta_n = self.n2_eff * i_cav
        detuning_term = 2.0 * q_eff * (delta_n / self.n_aln)
        t_lorentz = 1.0 / (1.0 - 1j * detuning_term)
        return torch.exp(-0.5 * alpha_eff * self.d * self.xi_res) * t_lorentz, q_eff

    def forward(self, u_sig, u_ctrl=None):
        t, _ = self.transmittance(u_sig, u_ctrl)
        if u_ctrl is not None:
            return u_sig * t, u_ctrl * t
        return u_sig * t


class DiffractiveLayerASM(nn.Module):
    """
    Crystal-medium diffractive propagation layer (MgO:LiNbO3, n = 2.20) using ASM
    with strict evanescent-mode cutoff and a 20th-order adiabatic absorbing window (ABM).
    """
    def __init__(self, n_pix=2048, pitch=0.20e-6, wavelength=405e-9, n_refr=2.2, z_gap=1.25e-3, r_abm=135.0e-6):
        super().__init__()
        self.k_med = (2.0 * np.pi / wavelength) * n_refr

        fx = torch.fft.fftfreq(n_pix, d=pitch)
        fy = torch.fft.fftfreq(n_pix, d=pitch)
        FX, FY = torch.meshgrid(fx, fy, indexing='ij')
        k_sq = (2.0 * np.pi * FX)**2 + (2.0 * np.pi * FY)**2

        arg = self.k_med**2 - k_sq
        prop_mask = arg > 0.0
        kz = torch.sqrt(torch.clamp(arg, min=0.0))
        h_prop = torch.where(prop_mask, torch.exp(1j * kz * z_gap).to(torch.complex64), torch.zeros_like(kz, dtype=torch.complex64))
        self.register_buffer("H_PROP", h_prop)

        x = (torch.arange(n_pix) - n_pix / 2.0) * pitch
        y = (torch.arange(n_pix) - n_pix / 2.0) * pitch
        X, Y = torch.meshgrid(x, y, indexing='ij')
        r_norm = torch.sqrt(X**2 + Y**2) / r_abm
        self.register_buffer("PML", torch.exp(-(r_norm ** 20)))

    def forward(self, u):
        return torch.fft.ifft2(torch.fft.fft2(u) * self.H_PROP) * self.PML


class HyperSphereD2NN(nn.Module):
    """
    Canonical D2NN diffractive path with a symmetric three-lens Gaussian scheme,
    physical relay aperture diaphragms (theta_lens = 5.27 deg, R_lens = 115.3 um),
    and zero-aliasing grid pitch (0.20 um).
    """
    def __init__(self, n_pix=2048, pitch=0.20e-6, wavelength=405e-9, n_refr=2.2,
                 z_gap=1.25e-3, theta_lens_deg=5.27):
        super().__init__()
        self.prop = DiffractiveLayerASM(n_pix, pitch, wavelength, n_refr, z_gap)
        self.bic = MergingQuasiBICMetasurfaceAlN(n_pix, pitch, wavelength, n_refr)

        x = (torch.arange(n_pix) - n_pix / 2.0) * pitch
        y = (torch.arange(n_pix) - n_pix / 2.0) * pitch
        X, Y = torch.meshgrid(x, y, indexing='ij')
        R = torch.sqrt(X**2 + Y**2)
        self.register_buffer("X", X)
        self.register_buffer("Y", Y)

        k_med = (2.0 * np.pi / wavelength) * n_refr
        r_lens = z_gap * np.tan(np.deg2rad(theta_lens_deg))
        self.register_buffer("RELAY_APERTURE", (R <= r_lens).to(torch.complex64))

        phi_routing = -(k_med / (2.0 * z_gap)) * (X**2 + Y**2)
        self.masks = nn.ParameterList([
            nn.Parameter(torch.remainder(phi_routing, 2.0 * np.pi)),
            nn.Parameter(torch.remainder(phi_routing, 2.0 * np.pi)),
            nn.Parameter(torch.remainder(phi_routing, 2.0 * np.pi))
        ])

    def forward(self, u_sig, u_ctrl=None):
        for i, mask in enumerate(self.masks):
            phase = torch.exp(1j * mask)
            if i > 0:
                u_sig = u_sig * self.RELAY_APERTURE
                if u_ctrl is not None:
                    u_ctrl = u_ctrl * self.RELAY_APERTURE
            u_sig = self.prop(u_sig * phase)
            if u_ctrl is not None:
                u_ctrl = self.prop(u_ctrl * phase)
            if i < len(self.masks) - 1:
                if u_ctrl is not None:
                    u_sig, u_ctrl = self.bic(u_sig, u_ctrl)
                else:
                    u_sig = self.bic(u_sig)
        return (u_sig, u_ctrl) if u_ctrl is not None else u_sig


if __name__ == "__main__":
    torch.manual_seed(42)
    dev = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"[*] PyTorch version: {torch.__version__} | Device: {dev}")
    if dev.type == "cuda":
        print(f"[*] GPU device: {torch.cuda.get_device_name(0)}")

    n_pix = 2048
    pitch = 0.20e-6
    model = HyperSphereD2NN(n_pix=n_pix, pitch=pitch).to(dev)

    inp_hetu = (1.0e5 * torch.exp(-((model.X + 90.0e-6)**2 + model.Y**2) / (12.0e-6)**2)).to(torch.complex64)
    inp_abhava = (1.8e6 * torch.exp(-(model.X**2 + (model.Y - 150.0e-6)**2) / (8.0e-6)**2)).to(torch.complex64)

    with torch.no_grad():
        u_b1_h = model.prop(inp_hetu * torch.exp(1j * model.masks[0]))
        u_b1_a = model.prop(inp_abhava * torch.exp(1j * model.masks[0]))
        i_cav_h = model.bic._cavity_intensity(u_b1_h).max().item() / 1e4
        i_cav_a = model.bic._cavity_intensity(u_b1_a).max().item() / 1e4
        _, q_eff_val = model.bic.transmittance(u_b1_h, u_b1_a)

        out_valid = model(inp_hetu)
        intensity_valid = (torch.abs(out_valid)**2) * model.bic.field_to_intensity
        sadhya_signal = intensity_valid[1399:1549, 949:1099].mean().item()
        background = intensity_valid.mean().item() + 1e-12
        unused_port = intensity_valid[949:1099, 1399:1549].mean().item() + 1e-12
        cr = 10.0 * np.log10(sadhya_signal / background)
        port_iso = 10.0 * np.log10(sadhya_signal / unused_port)

        out_hetu_blk, out_abhava_dmp = model(inp_hetu, inp_abhava)
        intensity_blk = (torch.abs(out_hetu_blk)**2) * model.bic.field_to_intensity
        sadhya_blocked = intensity_blk[1399:1549, 949:1099].mean().item() + 1e-12
        er_actual = 10.0 * np.log10(sadhya_signal / sadhya_blocked)

        abhava_in_int = ((torch.abs(inp_abhava)**2) * model.bic.field_to_intensity)[949:1099, 1699:1849].mean().item()
        abhava_dump_rem = ((torch.abs(out_abhava_dmp)**2) * model.bic.field_to_intensity)[949:1099, 199:349].mean().item() + 1e-15
        abm_dump_db = 10.0 * np.log10(abhava_in_int / abhava_dump_rem)

        q_min_aperture = model.bic.Q_PROFILE[model.bic.APERTURE_CONE_MASK].min().item()
        print(f"[*] BIC1 Peak I_cav (Hetu):   {i_cav_h/1e6:.2f} MW/cm^2 | (Abhāva): {i_cav_a/1e9:.3f} GW/cm^2 | Q_eff: {q_eff_val.item():.1f}")
        print(f"[+] Verified logical routing contrast CR (Sādhya vs grid):         {cr:.2f} dB")
        print(f"[+] Inside-aperture port isolation (Sādhya vs Y=+90um, r=90um):    {port_iso:.2f} dB")
        print(f"[+] Actual blocking extinction ratio ER (Abhāva, TCMT Fourier-Q):  {er_actual:.2f} dB")
        print(f"[+] Spent Abhāva ABM dump attenuation (Y = -150 um):               {abm_dump_db:.2f} dB")
        print(f"[+] Minimum Quasi-BIC Q-factor within +-6 deg aperture:            Q_min = {q_min_aperture:.1f}")
