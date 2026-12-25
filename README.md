# Equality of Real and Integer Optimal Golomb Ruler Lengths Up to Seven Marks (`k ≤ 6`)

[![ORCID 0009-0001-8385-9704](https://img.shields.io/badge/ORCID-0009--0001--8385--9704-a6ce39)](https://orcid.org/0009-0001-8385-9704)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

Unconditional **Lean 4.37.1 + Mathlib v4.37.1** formalization proving that real-mark relaxation with unit pairwise distance separation cannot shorten optimal integer Golomb rulers up to seven marks (`k ≤ 6`, optimal lengths `0, 1, 3, 6, 11, 17, 25`; E. Notik, `arXiv:2611.22656v3`; `FormalConjectures/Arxiv/2611.22656/RealGolombRulers.lean`).

- **Author:** Aleksei Voskresenskii ([ORCID `0009-0001-8385-9704`](https://orcid.org/0009-0001-8385-9704))
- **Toolchain:** `leanprover/lean4:v4.37.1` + `mathlib4` `v4.37.1`
- **Verification Kernels:** `Lean` (`v4.37.1`), `con-ron`, and `NanoDa` via `lake comparator`
- **Axioms:** `propext`, `Classical.choice`, `Quot.sound` (`0` `sorry`, `0` `native_decide`)
- **Methodology Reference:** *Action Sufficiency, Resource Economy, and Distributed Intelligence* ([`doi:10.5281/zenodo.25601139`](https://doi.org/10.5281/zenodo.25601139))
- **License:** Apache-2.0

---

## Advertised Theorems (`Challenge.lean` / `Solution.lean`)

1. **`RealGolombRulers.real_and_integer_optima_agree_le_six`** — for all `k ≤ 6` and every real Golomb ruler `x : Fin (k + 1) → ℝ`, there exists an integer Golomb ruler `y : Fin (k + 1) → ℤ` with `(y (Fin.last k) : ℝ) ≤ x (Fin.last k)`.
2. **`RealGolombRulers.seven_mark_real_golomb_lower_bound`** — `(25 : ℝ) ≤ x (Fin.last 6)` for every seven-mark real Golomb ruler `x : Fin 7 → ℝ`.

---

## Repository Structure

- `Challenge.lean` — standalone human-auditable statement surface importing only `Mathlib`.
- `Solution.lean` — exports all proved theorems matching `Challenge.lean` and `comparator.json`.
- `RealGolombRulers/Defs.lean` — shared `IsRuler` definition matching `FormalConjectures`.
- `RealGolombRulers/Core.lean` — reflective integer Farkas certificate verifier (`checkTree_sound`) and inductive bounds (`0 sorry`, `0 native_decide`).
- `RealGolombRulers.lean` — top-level library module.
- `comparator.json` — `lake comparator` verification contract.
- `formalization.yaml` — Palomar `v0.4` formalization metadata.

---

## Building and Verifying

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build
ruby scripts/validate-formalization.rb
./scripts/verify-comparator.sh
```

Submissions to Palomar use [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
