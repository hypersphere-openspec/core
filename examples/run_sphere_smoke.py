#!/usr/bin/env python3
# Minimal domain sphere verification runner
import sys
from pathlib import Path

def parse_simple_yaml(path: Path) -> dict:
    data = {}
    with open(path, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            if ":" in line:
                k, v = line.split(":", 1)
                data[k.strip()] = v.strip().strip('"').strip("'")
    return data

def verify_sphere(path: Path):
    print(f"[*] Validating sphere: {path.name}")
    data = parse_simple_yaml(path)
    required = ["schema_version", "sphere_id", "domain", "hypertree_width"]
    for field in required:
        if field not in data:
            print(f"[-] Missing field: {field}")
            return False
    print(f"[+] Sphere ID: {data['sphere_id']}")
    print(f"[+] Hypertree Width invariant: hw = {data['hypertree_width']}")
    print(f"[PASS] {path.name} validated successfully.\n")
    return True

if __name__ == "__main__":
    ex_dir = Path(__file__).parent
    all_ok = True
    for p in ex_dir.glob("*.yaml"):
        if not verify_sphere(p):
            all_ok = False
    sys.exit(0 if all_ok else 1)
