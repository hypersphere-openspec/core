{-# OPTIONS --cubical --safe --guardedness #-}

module HyperSphere.Core.FibrationNavyaNyaya where

open import Cubical.Foundations.Prelude
open import Cubical.Data.Empty renaming (rec to ⊥-elim)
open import Cubical.Data.Sum
open import Cubical.Data.Sigma
open import Cubical.Data.Unit using (Unit; tt)

-- 1. Navya-Nyāya relational types
data RelationType : Set where
  Samyoga  : RelationType
  Samavaya : RelationType
  Svarupa  : RelationType

-- 2. Grothendieck fibered predication semantics over contextualized locus base B
module CoreFibrations
  {ℓ : Level} (ℓ′ : Level)
  (LocusSpace : Type ℓ) (PropId Delim : Type ℓ) where

  record Predicate : Type (ℓ-max ℓ (ℓ-suc ℓ′)) where
    constructor make-predicate
    field
      prop-id : PropId
      rel     : RelationType
      delim   : Delim
      P       : LocusSpace → Type ℓ′
      is-prop : ∀ (x : LocusSpace) → (a b : P x) → a ≡ b

  ValidPredicate : Predicate → Type (ℓ-max ℓ ℓ′)
  ValidPredicate P = Σ[ l ∈ LocusSpace ] (P .Predicate.P l)

  PrasiddhaHetu : Predicate → Type (ℓ-max ℓ ℓ′)
  PrasiddhaHetu H = Σ[ l ∈ LocusSpace ] (H .Predicate.P l)

  PrasiddhaSadhya : Predicate → Type (ℓ-max ℓ ℓ′)
  PrasiddhaSadhya = ValidPredicate

  Abhava : Predicate → LocusSpace → Type ℓ′
  Abhava P x = P .Predicate.P x → ⊥

  PrasiddhaPratiyogin : Predicate → Type (ℓ-max ℓ ℓ′)
  PrasiddhaPratiyogin S = Σ[ l ∈ LocusSpace ] (Abhava S l)

  DecInhere : Predicate → Type (ℓ-max ℓ ℓ′)
  DecInhere P = ∀ (x : LocusSpace) → (P .Predicate.P x) ⊎ (P .Predicate.P x → ⊥)

  record SiddhantaLaksanaVyapti (H S : Predicate) : Type (ℓ-max ℓ (ℓ-suc ℓ′)) where
    constructor make-siddhanta-vyapti
    field
      hetu-witness       : PrasiddhaHetu H
      sadhya-witness     : PrasiddhaSadhya S
      pratiyogin-witness : PrasiddhaPratiyogin S
      no-counter-absence :
        ∀ (x : LocusSpace)
        → H .Predicate.P x
        → ∀ (A : Predicate)
        → Abhava A x
        → ValidPredicate A
        → (A ≡ S → ⊥)

  record SoundVyapti (H S : Predicate) : Type (ℓ-max ℓ ℓ′) where
    constructor make-sound-vyapti
    field
      hetu-witness       : PrasiddhaHetu H
      sadhya-witness     : PrasiddhaSadhya S
      pratiyogin-witness : PrasiddhaPratiyogin S
      implication        : ∀ (x : LocusSpace) → H .Predicate.P x → S .Predicate.P x

  dvi-abhava-elim :
    (P : Predicate)
    (dec : DecInhere P)
    (x : LocusSpace)
    → ((Abhava P x → ⊥) → P .Predicate.P x)
  dvi-abhava-elim P dec x not-not-p with dec x
  ... | inl p     = p
  ... | inr not-p = ⊥-elim (not-not-p not-p)

  lift-vyapti :
    (H S : Predicate)
    → DecInhere S
    → SiddhantaLaksanaVyapti H S
    → SoundVyapti H S
  lift-vyapti H S decS gangesa =
    make-sound-vyapti
      (gangesa .SiddhantaLaksanaVyapti.hetu-witness)
      (gangesa .SiddhantaLaksanaVyapti.sadhya-witness)
      (gangesa .SiddhantaLaksanaVyapti.pratiyogin-witness)
      (λ x hx → dvi-abhava-elim S decS x
        (λ not-sx → gangesa .SiddhantaLaksanaVyapti.no-counter-absence
                      x hx S not-sx (gangesa .SiddhantaLaksanaVyapti.sadhya-witness) refl))

  record AnvayinVyapti (H S : Predicate) : Type (ℓ-max ℓ ℓ′) where
    constructor make-anvayin-vyapti
    field
      hetu-witness : PrasiddhaHetu H
      implication  : ∀ (x : LocusSpace) → H .Predicate.P x → S .Predicate.P x

  CanonicalVyapti : Predicate → Predicate → Type (ℓ-max ℓ (ℓ-suc ℓ′))
  CanonicalVyapti H S =
    SiddhantaLaksanaVyapti H S
    ⊎ ((PrasiddhaPratiyogin S → ⊥) × AnvayinVyapti H S)

  record SoundSection (H S : Predicate) : Type (ℓ-max ℓ ℓ′) where
    constructor make-sound-section
    field
      hetu-witness   : PrasiddhaHetu H
      sadhya-witness : PrasiddhaSadhya S
      implication    : ∀ (x : LocusSpace) → H .Predicate.P x → S .Predicate.P x

  sound-vyapti-to-section : {H S : Predicate} → SoundVyapti H S → SoundSection H S
  sound-vyapti-to-section sv =
    make-sound-section
      (sv .SoundVyapti.hetu-witness)
      (sv .SoundVyapti.sadhya-witness)
      (sv .SoundVyapti.implication)

  lift-canonical-vyapti :
    (H S : Predicate)
    → DecInhere S
    → CanonicalVyapti H S
    → SoundSection H S
  lift-canonical-vyapti H S decS (inl gangesa) =
    sound-vyapti-to-section (lift-vyapti H S decS gangesa)
  lift-canonical-vyapti H S _ (inr (_ , anv)) =
    let hw  = anv .AnvayinVyapti.hetu-witness
        imp = anv .AnvayinVyapti.implication
    in make-sound-section hw (hw .fst , imp (hw .fst) (hw .snd)) imp

  -- 3. Explicit 2D Kan square: vertical 2-morphism over id_p in ∫_B S
  pancavayava-kan-square-correct :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    (i j : I)
    → S .Predicate.P (p_locus i)
  pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i j =
    let v_law = v_sound .SoundVyapti.implication
        s-transp : S .Predicate.P (p_locus i)
        s-transp = transp (λ k → S .Predicate.P (p_locus (i ∧ k))) (~ i) (v_law l0 h0)

        s-derived : S .Predicate.P (p_locus i)
        s-derived = v_law (p_locus i) (transp (λ k → H .Predicate.P (p_locus (i ∧ k))) (~ i) h0)

        sq-path : s-transp ≡ s-derived
        sq-path = S .Predicate.is-prop (p_locus i) s-transp s-derived
    in sq-path j

  -- 4. Total 2-cell in the fibration total space E_S = Σ[ x ∈ LocusSpace ] S(x)
  pancavayava-total-2cell :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    (i j : I)
    → Σ[ x ∈ LocusSpace ] (S .Predicate.P x)
  pancavayava-total-2cell H S l0 l1 p_locus h0 v_sound i j =
    p_locus i , pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i j

  -- 5. Canonical dependent path-of-paths type (PathP) for the 2-cell with closed boundaries
  pancavayava-kan-square-pathp :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    → PathP (λ j → PathP (λ i → S .Predicate.P (p_locus i))
              (pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i0 j)
              (pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i1 j))
            (λ i → transp (λ k → S .Predicate.P (p_locus (i ∧ k))) (~ i) (v_sound .SoundVyapti.implication l0 h0))
            (λ i → v_sound .SoundVyapti.implication (p_locus i) (transp (λ k → H .Predicate.P (p_locus (i ∧ k))) (~ i) h0))
  pancavayava-kan-square-pathp H S l0 l1 p_locus h0 v_sound j i =
    pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i j

  pancavayava-face-i0 :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    (j : I)
    → pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i0 j ≡ v_sound .SoundVyapti.implication l0 h0
  pancavayava-face-i0 H S l0 l1 p_locus h0 v_sound j =
    λ k → S .Predicate.is-prop l0
            (pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i0 j)
            (v_sound .SoundVyapti.implication l0 h0)
            k

  pancavayava-true-kan :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    → S .Predicate.P l1
  pancavayava-true-kan H S l0 l1 p_locus h0 v_sound =
    pancavayava-kan-square-correct H S l0 l1 p_locus h0 v_sound i1 i1

  pancavayava-proof-uniqueness :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p_locus : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    (term1 term2 : S .Predicate.P l1)
    → term1 ≡ term2
  pancavayava-proof-uniqueness H S l0 l1 p_locus h0 v_sound term1 term2 =
    S .Predicate.is-prop l1 term1 term2

  -- 6. Definitional reduction to transported reason and propositional regularity under reflexivity
  pancavayava-refl-transport :
    (H S : Predicate)
    (l0 : LocusSpace)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    → pancavayava-true-kan H S l0 l0 (λ _ → l0) h0 v_sound
      ≡ v_sound .SoundVyapti.implication l0 (transport refl h0)
  pancavayava-refl-transport H S l0 h0 v_sound = refl

  pancavayava-refl-coherence :
    (H S : Predicate)
    (l0 : LocusSpace)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    → pancavayava-true-kan H S l0 l0 (λ _ → l0) h0 v_sound
      ≡ v_sound .SoundVyapti.implication l0 h0
  pancavayava-refl-coherence H S l0 h0 v_sound =
    cong (v_sound .SoundVyapti.implication l0) (transportRefl h0)

  -- 7. Theorem on proof invariance with respect to non-homotopic paths in base B
  pancavayava-holonomy-invariance :
    (H S : Predicate)
    (l0 l1 : LocusSpace)
    (p q : Path LocusSpace l0 l1)
    (h0 : H .Predicate.P l0)
    (v_sound : SoundVyapti H S)
    → pancavayava-true-kan H S l0 l1 p h0 v_sound ≡ pancavayava-true-kan H S l0 l1 q h0 v_sound
  pancavayava-holonomy-invariance H S l0 l1 p q h0 v_sound =
    S .Predicate.is-prop l1
      (pancavayava-true-kan H S l0 l1 p h0 v_sound)
      (pancavayava-true-kan H S l0 l1 q h0 v_sound)

-- 8. Concrete --safe instantiation smoke test: Parvata (Mountain) + Dhuma -> Vahni
module SmokeTestParvata where

  data Locus : Type ℓ-zero where
    Parvata  : Locus
    Mahanasa : Locus
    Hrada    : Locus

  data PropSym : Type ℓ-zero where
    Dhuma : PropSym
    Vahni : PropSym

  open CoreFibrations ℓ-zero Locus PropSym Unit

  dhuma-fam : Locus → Type ℓ-zero
  dhuma-fam Parvata  = Unit
  dhuma-fam Mahanasa = Unit
  dhuma-fam Hrada    = ⊥

  vahni-fam : Locus → Type ℓ-zero
  vahni-fam Parvata  = Unit
  vahni-fam Mahanasa = Unit
  vahni-fam Hrada    = ⊥

  isProp-dhuma : ∀ x (a b : dhuma-fam x) → a ≡ b
  isProp-dhuma Parvata  tt tt = refl
  isProp-dhuma Mahanasa tt tt = refl
  isProp-dhuma Hrada    () _

  isProp-vahni : ∀ x (a b : vahni-fam x) → a ≡ b
  isProp-vahni Parvata  tt tt = refl
  isProp-vahni Mahanasa tt tt = refl
  isProp-vahni Hrada    () _

  H-dhuma : Predicate
  H-dhuma = make-predicate Dhuma Samyoga tt dhuma-fam isProp-dhuma

  S-vahni : Predicate
  S-vahni = make-predicate Vahni Samyoga tt vahni-fam isProp-vahni

  dec-vahni : DecInhere S-vahni
  dec-vahni Parvata  = inl tt
  dec-vahni Mahanasa = inl tt
  dec-vahni Hrada    = inr (λ x → x)

  no-abs : ∀ x → dhuma-fam x → ∀ A → Abhava A x → ValidPredicate A → (A ≡ S-vahni → ⊥)
  no-abs Parvata  tt A ab _ eq = ab (transport (λ i → Predicate.P (eq (~ i)) Parvata) tt)
  no-abs Mahanasa tt A ab _ eq = ab (transport (λ i → Predicate.P (eq (~ i)) Mahanasa) tt)
  no-abs Hrada    () _ _  _ _

  gangesa-dhuma-vahni : SiddhantaLaksanaVyapti H-dhuma S-vahni
  gangesa-dhuma-vahni =
    make-siddhanta-vyapti
      (Mahanasa , tt)
      (Mahanasa , tt)
      (Hrada , (λ x → x))
      no-abs

  nigamana-parvata : S-vahni .Predicate.P Parvata
  nigamana-parvata =
    pancavayava-true-kan H-dhuma S-vahni Parvata Parvata refl tt
      (lift-vyapti H-dhuma S-vahni dec-vahni gangesa-dhuma-vahni)
