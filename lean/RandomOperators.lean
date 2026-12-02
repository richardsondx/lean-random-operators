import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# lean-random-operators, Tier 1 pilot

This library builds the recorded two-site Anderson dimer
class in Lean, and states the Anderson localization class,
the absence of diffusion class, and the quantum unique
ergodicity class as recorded schema forms in the same file.

The proved layer is the spectral algebra of the dimer.
Two sites carry site potentials e1 and e2 in a disorder
window, and a hopping t joins them. The two eigenvalues
are recorded by the quadratic formula: a centre, half the
sum of the potentials, plus or minus a radius, the square
root of the squared half difference plus t squared. For
this class this file proves that the eigenvalues sum to
e1 plus e2, that their product is e1 times e2 minus
t squared, the recorded characteristic identity of the
dimer, that the lower eigenvalue sits at or below the
upper one, that the radius squared is at least t squared
and the radius is at least the absolute value of t, that
the centre stays in the disorder window when both
potentials sit in it, and the resolvent identity for the
recorded resolvent value at a real point away from the
spectrum.

The stated layer is the lattice theory. The Anderson
localization class of Commons PC-000572 to PC-000575,
the absence of diffusion class in the localized regime,
and the quantum unique ergodicity class of the spectral
theory area are stated as recorded schema forms with
named parameters. Each one is labelled a recorded schema
form in its docstring. No localization result and no
quantum unique ergodicity result is proved here. That
layer is the GAP step.

Physlib holds zero files on Anderson, localization,
random operators, random Schroedinger operators, quantum
unique ergodicity, and Berry random waves. Mathlib holds
88 files on the word Anderson, all namesakes such as the
author name Aaron Anderson, and 270 files on the word
localization, all algebraic localization of rings and
modules, a different meaning. Mathlib holds 3 files on
the words spectral theory and Physlib holds 7, all
generic spectral theory for operators. Generic spectral
theory in Mathlib is a tool, not a random operator
theory. No file in either library holds a random
operator or a localization result. The audit is in the
expansion run workspace, file evidence/audit-x6.txt.

The OpenRSI problem classes this library records: the
random operators and localization subfield, 6 problems,
with PC-000572, PC-000573, PC-000574, and PC-000575 at
its head, and the spectral theory and quantum chaos
subfield, 8 problems, with PC-000606 on quantum unique
ergodicity and PC-000607 on the Berry random wave limit.
This file covers the dimer algebra at the level above.
The lattice Anderson model itself is not built here.
GAP.md names each gap.

This file proves the first theorems of the recorded
dimer class. It states recorded schema forms of the
localization and ergodicity classes. It does not prove
them. GAP.md names each gap.
-/

namespace RandomOperators

/-- The centre of the recorded Anderson dimer: half the
sum of the two site potentials. -/
noncomputable def centre (e1 e2 : ℝ) : ℝ := (e1 + e2) / 2

/-- The radius of the recorded Anderson dimer: the square
root of the squared half difference of the potentials
plus the squared hopping. -/
noncomputable def radius (e1 e2 t : ℝ) : ℝ :=
  Real.sqrt (((e1 - e2) / 2) ^ 2 + t ^ 2)

/-- The upper eigenvalue of the recorded Anderson dimer,
by the quadratic formula: centre plus radius. -/
noncomputable def eigPlus (e1 e2 t : ℝ) : ℝ := centre e1 e2 + radius e1 e2 t

/-- The lower eigenvalue of the recorded Anderson dimer,
by the quadratic formula: centre minus radius. -/
noncomputable def eigMinus (e1 e2 t : ℝ) : ℝ := centre e1 e2 - radius e1 e2 t

/-- The recorded resolvent value at a real point z away
from a recorded eigenvalue E: one over z minus E. -/
noncomputable def resolvent (z E : ℝ) : ℝ := 1 / (z - E)

/-- A recorded schema form of the Anderson localization
class, Commons PC-000572 to PC-000575. PC-000572 is
"Exponential localization of the planar Anderson model
at any positive disorder". PC-000573 is "Linear
mean-square displacement at fixed weak disorder in the
3D Anderson model". PC-000574 is "Diffusive upper bound
for the mean-square displacement in the Anderson
model". PC-000575 is "Smoothness of the integrated
density of states at all positive Anderson disorder".
`IsLocalized` is a parameter: `IsLocalized d W` marks
that the Anderson model in dimension d at disorder
strength W has exponentially localized eigenstates.
The schema says localization holds in each dimension
at each positive disorder, the form the Commons
problems ask for. The random operator layer itself, a
probability space of site potentials and an operator on
a lattice, is not built here. That layer is the GAP
step. This file does not prove this statement. -/
def AndersonLocalizationStatement
    (IsLocalized : ℕ → ℝ → Prop) : Prop :=
  ∀ d : ℕ, ∀ W : ℝ, 0 < W → IsLocalized d W

/-- A recorded schema form of the absence of diffusion
class in the localized regime, part of the same Commons
area as PC-000572 to PC-000575. `MeanSquareBounded` is
a parameter: `MeanSquareBounded d W` marks that the
disorder averaged mean-square displacement of the
Anderson model in dimension d at disorder strength W
stays bounded in time. The schema says bounded
displacement holds in dimension 1 at each positive
disorder. The transport layer itself, time evolution
under a random operator, is not built here. That layer
is the GAP step. This file does not prove this
statement. -/
def DiffusionAbsenceStatement
    (MeanSquareBounded : ℕ → ℝ → Prop) : Prop :=
  ∀ W : ℝ, 0 < W → MeanSquareBounded 1 W

/-- A recorded schema form of the quantum unique
ergodicity class, of the spectral theory and quantum
chaos Commons area, PC-000606 "Quantum unique
ergodicity in negative curvature" and PC-000607 "Berry
random-wave limit on negatively curved surfaces".
`IsQUE` is a parameter: `IsQUE S` marks that the
eigenfunctions on the surface or domain S equidistribute
in the high energy limit, in the sense of Shnirelman
1974. The schema says such a class exists with a named
surface parameter. The eigenfunction layer itself, and
the Berry random wave model of 1977, are not built
here. That layer is the GAP step. This file does not
prove this statement. -/
def QuantumUniqueErgodicityStatement
    (IsQUE : ℝ → Prop) : Prop :=
  ∃ S : ℝ, IsQUE S

/-- The two dimer eigenvalues sum to the sum of the site
potentials. -/
theorem eig_sum (e1 e2 t : ℝ) :
    eigPlus e1 e2 t + eigMinus e1 e2 t = e1 + e2 := by
  unfold eigPlus eigMinus centre
  ring

/-- The product of the two dimer eigenvalues is the
recorded characteristic identity of the dimer: e1 times
e2 minus t squared. -/
theorem eig_prod (e1 e2 t : ℝ) :
    eigPlus e1 e2 t * eigMinus e1 e2 t = e1 * e2 - t ^ 2 := by
  have hr2 : (radius e1 e2 t) ^ 2
      = ((e1 - e2) / 2) ^ 2 + t ^ 2 := by
    unfold radius
    exact Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))
  have hmul : eigPlus e1 e2 t * eigMinus e1 e2 t
      = (centre e1 e2) ^ 2 - (radius e1 e2 t) ^ 2 := by
    unfold eigPlus eigMinus
    ring
  rw [hmul, hr2]
  unfold centre
  ring

/-- The lower dimer eigenvalue sits at or below the
upper one. The radius is a square root, hence
nonnegative. -/
theorem eigMinus_le_eigPlus (e1 e2 t : ℝ) :
    eigMinus e1 e2 t ≤ eigPlus e1 e2 t := by
  unfold eigPlus eigMinus radius
  have h : 0 ≤ Real.sqrt (((e1 - e2) / 2) ^ 2 + t ^ 2) :=
    Real.sqrt_nonneg _
  linarith

/-- The radius squared is at least the hopping squared.
The radius squared is the squared half difference plus
t squared, by the square of a square root. -/
theorem radius_ge_hopping (e1 e2 t : ℝ) :
    t ^ 2 ≤ (radius e1 e2 t) ^ 2 := by
  have hr2 : (radius e1 e2 t) ^ 2
      = ((e1 - e2) / 2) ^ 2 + t ^ 2 := by
    unfold radius
    exact Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))
  rw [hr2]
  exact le_add_of_nonneg_left (sq_nonneg _)

/-- The radius is at least the absolute value of the
hopping. -/
theorem radius_nonneg_abs (e1 e2 t : ℝ) :
    |t| ≤ radius e1 e2 t := by
  unfold radius
  calc |t| = Real.sqrt (t ^ 2) := by
        rw [Real.sqrt_sq_eq_abs]
    _ ≤ Real.sqrt (((e1 - e2) / 2) ^ 2 + t ^ 2) :=
        Real.sqrt_le_sqrt (le_add_of_nonneg_left (sq_nonneg _))

/-- The dimer centre stays in the recorded disorder
window: if both site potentials sit in minus W over 2
to W over 2, so does their centre. -/
theorem centre_mem_window {e1 e2 W : ℝ}
    (h1 : -W / 2 ≤ e1) (h2 : e1 ≤ W / 2)
    (h3 : -W / 2 ≤ e2) (h4 : e2 ≤ W / 2) :
    -W / 2 ≤ centre e1 e2 ∧ centre e1 e2 ≤ W / 2 := by
  unfold centre
  constructor <;> linarith

/-- The resolvent identity for the recorded resolvent
value: the difference at two points away from the
spectrum is the difference of the points over the
product of the two shifted points. -/
theorem resolvent_identity {z w E : ℝ}
    (h1 : z - E ≠ 0) (h2 : w - E ≠ 0) :
    resolvent z E - resolvent w E
      = (w - z) / ((z - E) * (w - E)) := by
  unfold resolvent
  field_simp
  ring

end RandomOperators

#print axioms RandomOperators.eig_sum
#print axioms RandomOperators.eig_prod
#print axioms RandomOperators.eigMinus_le_eigPlus
#print axioms RandomOperators.radius_ge_hopping
#print axioms RandomOperators.radius_nonneg_abs
#print axioms RandomOperators.centre_mem_window
#print axioms RandomOperators.resolvent_identity
