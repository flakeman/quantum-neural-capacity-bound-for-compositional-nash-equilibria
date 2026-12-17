# Quantum Neural Capacity Bound For Compositional Nash Equilibria

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25321567.svg)](https://doi.org/10.5281/zenodo.25321567)

[![Lean 4 CI](https://github.com/flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria/actions/workflows/lean.yml/badge.svg)](https://github.com/flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria/actions/workflows/lean.yml) [![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

Machine-checked cross-domain formalization in **Lean 4** (`leanprover/lean4:v4.36.0`) by **Vladimir Kulanov**.

## Overview & Motivation
This repository provides a reproducible, kernel-verified formalization uniting **Quantum Computing & Quantum Info × Formal Semantics & Linguistics × Game Theory & Equilibria × Cognitive Neuroscience**. All proofs adhere to a strict **zero-`sorry` policy** and depend solely on standard Lean 4 core axioms.

## Repository Structure
- `Challenge.lean` — formal theorem statement and `#print axioms` verification
- `Module/Proof.lean` — complete machine-checked proof
- `paper.tex` / `paper.pdf` — accompanying scientific preprint
- `.github/workflows/lean.yml` — automated Lean 4 CI verification
- `CITATION.cff` — citation metadata

## Quick Start & Verification
```bash
git clone https://github.com/flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria.git
cd quantum-neural-capacity-bound-for-compositional-nash-equilibria
lake build
```

## Citation
If you use this formalization in your research, please cite it using `CITATION.cff` or:
```bibtex
@software{kulanov2026_quantum_neural_capacity_bound_for_compositional_nash_equilibria,
  author = {Kulanov, Vladimir},
  title = {Quantum Neural Capacity Bound For Compositional Nash Equilibria},
  year = {2026},
  url = {https://github.com/flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria}
}
```
