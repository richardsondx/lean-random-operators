# lean-random-operators

[![Lean](https://github.com/richardsondx/lean-random-operators/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-random-operators/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Random operators in Lean. The library builds the recorded two-site Anderson dimer class: two sites carry site potentials in a disorder window, a hopping joins them, and the two eigenvalues are recorded by the quadratic formula, a centre plus or minus a radius. It proves that the eigenvalues sum to the sum of the potentials, that their product is the product of the potentials minus the squared hopping, that the lower eigenvalue sits at or below the upper one, that the radius bounds the hopping, that the centre stays in the disorder window, and the resolvent identity at a real point away from the spectrum. It states the Anderson localization class, the absence of diffusion class, and the quantum unique ergodicity class as recorded schema forms with named parameters. It also states, each by its own statement, the linear mean-square displacement class at fixed weak disorder in dimension 3, the diffusive upper bound class for the mean-square displacement, and the smoothness class of the integrated density of states at all positive disorder, and it proves elementary facts about their recorded objects: positivity and scaling of the linear displacement form, nonnegativity of the diffusive bound and its value at time zero, and the zero to one range of the recorded integrated density of states value. No localization result for any operator is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded dimer class: two potentials, one hopping, and the eigenvalues the quadratic formula gives, with the lattice side as recorded schema forms. Generic spectral theory in Mathlib is a tool, not a random operator theory. Mathlib holds no random operator and no localization result. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on Anderson and localization. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Anderson 0 files in Physlib, 88 in Mathlib. Localization 0 and 270. Random operator 0 and 0. Random Schroedinger 0 and 0. Quantum unique ergodicity 0 and 0. Berry random 0 and 0. Spectral theory 7 and 3. The Mathlib Anderson hits are namesakes, such as the author name Aaron Anderson in file headers. The localization hits are algebraic localization of rings and modules, a different meaning of the word. The spectral theory hits are generic spectral theory for operators: the spectrum of an algebra element, the spectrum in an inner product space, and operator spectral theory files in Physlib. No Mathlib or Physlib file holds a random operator, an Anderson model, or a localization result.

## What Lean has checked

Thirteen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `eig_sum` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the two dimer eigenvalues sum to e1 plus e2, the sum of the site potentials.
- `eig_prod` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the product of the two dimer eigenvalues is e1 times e2 minus t squared. This is the recorded characteristic identity of the dimer.
- `eigMinus_le_eigPlus` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the lower dimer eigenvalue sits at or below the upper one. The radius is a square root, hence nonnegative.
- `radius_ge_hopping` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the radius squared is at least t squared, the hopping squared.
- `radius_nonneg_abs` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the radius is at least the absolute value of the hopping t.
- `centre_mem_window` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the dimer centre stays in the recorded disorder window. Both potentials in minus W over 2 to W over 2 is a hypothesis of the theorem, four bounds in all.
- `resolvent_identity` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the difference of the recorded resolvent values at two points is the difference of the points over the product of the two shifted points. Each point away from the spectrum, z minus E nonzero and w minus E nonzero, is a hypothesis of the theorem.
- `linearDisplacement_pos` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded linear mean-square displacement form, rate times t, is positive at a positive rate and a positive time.
- `linearDisplacement_scaling` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded linear mean-square displacement form scales linearly in time. Doubling the time doubles the value.
- `diffusiveBound_nonneg` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded diffusive bound, C times one plus the absolute value of t, is nonnegative for a nonnegative constant C, at each time.
- `diffusiveBound_at_zero` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded diffusive bound at time zero is the constant C itself.
- `integratedDensityValue_nonneg` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded integrated density of states value, E squared over one plus E squared, is nonnegative at each energy.
- `integratedDensityValue_lt_one` in [lean/RandomOperators.lean](lean/RandomOperators.lean): the recorded integrated density of states value is below one at each energy.

Six statements sit in the same file, stated and not proved:

- `AndersonLocalizationStatement`: a recorded schema form of the Anderson localization class, Commons PC-000572 to PC-000575. `IsLocalized` is a parameter that marks localization in each dimension at each disorder strength. The schema says localization holds in each dimension at each positive disorder.
- `DiffusionAbsenceStatement`: a recorded schema form of the absence of diffusion class in the localized regime, part of the same Commons area. `MeanSquareBounded` is a parameter that marks bounded mean-square displacement. The schema says bounded displacement holds in dimension 1 at each positive disorder.
- `QuantumUniqueErgodicityStatement`: a recorded schema form of the quantum unique ergodicity class, of the spectral theory and quantum chaos Commons area, PC-000606 and PC-000607. `IsQUE` is a parameter that marks equidistribution of eigenfunctions. The schema says such a class exists with a named surface parameter.
- `LinearMeanSquareDisplacementStatement`: a recorded schema form of the linear mean-square displacement class, Commons PC-000573. `MeanSquare` is a parameter that marks the disorder averaged mean-square displacement. The schema says there is a positive weak disorder threshold such that at each fixed disorder below it, in dimension 3, the displacement lies between two positive linear rates at all large times.
- `DiffusiveUpperBoundStatement`: a recorded schema form of the diffusive upper bound class, Commons PC-000574. `MeanSquare` is a parameter that marks the disorder averaged mean-square displacement. The schema says that in each dimension at least 2, at each positive disorder, the displacement at each time sits at or below the recorded diffusive bound for some positive constant.
- `IntegratedDensitySmoothnessStatement`: a recorded schema form of the smoothness class of the integrated density of states, Commons PC-000575. `IntegratedDensity` and `IsSmooth` are parameters that mark the integrated density of states and infinite differentiability in the energy. The schema says that in each dimension at least 2, at each positive disorder, the integrated density of states is smooth as a function of the energy.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded Anderson dimer class: centre, radius, and the two eigenvalues from the quadratic formula.
- The eigenvalue sum and the characteristic product identity of the dimer.
- The order of the two eigenvalues and the radius bounds on the hopping.
- The centre bound: the centre stays in the disorder window.
- The recorded resolvent value and its difference identity.
- Recorded schema forms, in Lean, of the Anderson localization class, the absence of diffusion class, and the quantum unique ergodicity class.
- Recorded schema forms, in Lean, each by its own statement, of the linear mean-square displacement class (PC-000573), the diffusive upper bound class (PC-000574), and the smoothness class of the integrated density of states (PC-000575), with elementary theorems about their recorded objects.

## What this project does not claim

- It does not prove localization for any operator.
- It does not prove linear growth of the mean-square displacement, a diffusive upper bound for it, or smoothness of the integrated density of states, for any operator.
- It does not build a random operator or a probability space.
- The dimer is a recorded two-site class. It is not the lattice Anderson model.
- No spectral theorem for the Anderson model is stated as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build RandomOperators
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/RandomOperators.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on Anderson, localization, random operators, random Schroedinger operators, quantum unique ergodicity, and Berry random waves. Mathlib holds no random operator and no localization result. Its audit hits are namesakes and a different meaning: the author name Aaron Anderson, and algebraic localization of rings and modules. Its spectral theory files are generic operator theory, a tool this project builds on. This project builds the recorded dimer class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-x6.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-random-operators,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-random-operators: Random operators and the Anderson dimer in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-random-operators}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
