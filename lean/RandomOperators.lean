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

Three of those Commons problems are also stated
individually in this file, each with its own recorded
objects. The recorded linear mean-square displacement
form is a rate times a time, and the linear
mean-square displacement class of PC-000573 asks for
two-sided linear growth of the mean-square displacement
at fixed weak disorder in dimension 3. The recorded
diffusive bound is a constant times one plus the
absolute value of the time, and the diffusive upper
bound class of PC-000574 asks that the mean-square
displacement stay at or below that bound in each
dimension at least 2 at each positive disorder. The
recorded integrated density of states value is the
squared energy over one plus the squared energy, a
value between zero and one, and the smoothness class
of PC-000575 asks that the integrated density of
states be smooth at each positive disorder. For each
of these recorded objects this file proves elementary
facts: positivity and scaling of the linear form,
nonnegativity and positivity of the diffusive bound,
and the zero to one range of the integrated density
of states value. The three individual classes are
stated as recorded schema forms. They are not proved
here.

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
PC-000573, PC-000574, and PC-000575 are now stated
individually in this file, each by its own statement.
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

/-- The recorded linear mean-square displacement form:
rate times t, with rate the recorded linear growth rate
and t the time. -/
def linearDisplacement (rate t : ℝ) : ℝ := rate * t

/-- A recorded schema form of the linear mean-square
displacement class, Commons PC-000573, "Linear
mean-square displacement at fixed weak disorder in the
3D Anderson model". The class is quantum diffusion at
fixed weak disorder in dimension 3: the disorder
averaged mean-square displacement grows linearly in
time, between two positive linear rates, at all large
times. `MeanSquare` is a parameter: `MeanSquare d W t`
is the disorder averaged mean-square displacement in
dimension d at disorder strength W at time t. The
schema says there is a positive weak disorder threshold
such that at each fixed disorder below it there are
constants c and C with c positive and c at most C, and
a time threshold, such that in dimension 3 the
displacement lies between c times t and C times t at
each time past the threshold. The random operator
layer itself, a probability space of site potentials
and an operator on a lattice, and the time evolution
under that operator, are not built here. That layer is
the GAP step. This file does not prove this statement. -/
def LinearMeanSquareDisplacementStatement
    (MeanSquare : ℕ → ℝ → ℝ → ℝ) : Prop :=
  ∃ W0 : ℝ, 0 < W0 ∧ ∀ W : ℝ, 0 < W → W < W0 →
    ∃ c C t0 : ℝ, 0 < c ∧ c ≤ C ∧ ∀ t : ℝ, t0 ≤ t →
      c * t ≤ MeanSquare 3 W t ∧ MeanSquare 3 W t ≤ C * t

/-- The recorded diffusive bound: C times one plus the
absolute value of t, with C the recorded diffusive
constant and t the time. -/
def diffusiveBound (C t : ℝ) : ℝ := C * (1 + |t|)

/-- A recorded schema form of the diffusive upper bound
class, Commons PC-000574, "Diffusive upper bound for
the mean-square displacement in the Anderson model".
The class is an upper bound of diffusive type: the
disorder averaged mean-square displacement grows at
most linearly in time, at each dimension at least 2
and each positive disorder. `MeanSquare` is a
parameter: `MeanSquare d W t` is the disorder averaged
mean-square displacement in dimension d at disorder
strength W at time t. The schema says that in each
dimension d at least 2, at each positive disorder W,
there is a positive recorded constant C such that the
displacement at each time t sits at or below the
recorded diffusive bound at C and t. This is an upper
bound only: it is not the bounded displacement of the
localized regime. The random operator layer itself, a
probability space of site potentials and an operator
on a lattice, and the time evolution under that
operator, are not built here. That layer is the GAP
step. This file does not prove this statement. -/
def DiffusiveUpperBoundStatement
    (MeanSquare : ℕ → ℝ → ℝ → ℝ) : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ W : ℝ, 0 < W →
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, MeanSquare d W t ≤ diffusiveBound C t

/-- The recorded integrated density of states value:
E squared over one plus E squared, with E the energy.
The value sits between zero and one, as an integrated
density of states value does. -/
noncomputable def integratedDensityValue (E : ℝ) : ℝ :=
  E ^ 2 / (1 + E ^ 2)

/-- A recorded schema form of the smoothness class of
the integrated density of states, Commons PC-000575,
"Smoothness of the integrated density of states at all
positive Anderson disorder". The class is infinite
differentiability of the integrated density of states
at every energy, at each dimension at least 2 and at
every positive disorder, with no exception for weak
disorder. `IntegratedDensity` is a parameter:
`IntegratedDensity d W E` is the integrated density of
states in dimension d at disorder strength W at energy
E, and `IsSmooth` is a parameter marking that a real
function of the energy is infinitely differentiable.
The schema says that in each dimension d at least 2,
at each positive disorder W, the integrated density of
states, as a function of the energy, is smooth. The
random operator layer itself, a probability space of
site potentials and an operator on a lattice, and the
finite volume eigenvalue counting limit that defines
the integrated density of states, are not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def IntegratedDensitySmoothnessStatement
    (IntegratedDensity : ℕ → ℝ → ℝ → ℝ)
    (IsSmooth : (ℝ → ℝ) → Prop) : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ W : ℝ, 0 < W →
    IsSmooth (fun E : ℝ => IntegratedDensity d W E)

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

/-- The recorded linear mean-square displacement form
is positive at a positive rate and a positive time. -/
theorem linearDisplacement_pos {rate t : ℝ}
    (hrate : 0 < rate) (ht : 0 < t) :
    0 < linearDisplacement rate t := by
  unfold linearDisplacement
  exact mul_pos hrate ht

/-- The recorded linear mean-square displacement form
scales linearly in time: doubling the time doubles the
value. -/
theorem linearDisplacement_scaling (rate t : ℝ) :
    linearDisplacement rate (2 * t)
      = 2 * linearDisplacement rate t := by
  unfold linearDisplacement
  ring

/-- The recorded diffusive bound is nonnegative for a
nonnegative constant, at each time. One plus the
absolute value of the time is positive. -/
theorem diffusiveBound_nonneg {C t : ℝ} (hC : 0 ≤ C) :
    0 ≤ diffusiveBound C t := by
  unfold diffusiveBound
  have h : 0 ≤ 1 + |t| := by
    have habs : 0 ≤ |t| := abs_nonneg t
    linarith
  exact mul_nonneg hC h

/-- The recorded diffusive bound at time zero is the
constant itself. -/
theorem diffusiveBound_at_zero (C : ℝ) :
    diffusiveBound C 0 = C := by
  unfold diffusiveBound
  simp

/-- The recorded integrated density of states value is
nonnegative at each energy. The denominator one plus
E squared is positive. -/
theorem integratedDensityValue_nonneg (E : ℝ) :
    0 ≤ integratedDensityValue E := by
  unfold integratedDensityValue
  have hden : 0 < 1 + E ^ 2 := by
    have hsq : 0 ≤ E ^ 2 := sq_nonneg E
    linarith
  exact div_nonneg (sq_nonneg E) hden.le

/-- The recorded integrated density of states value is
below one at each energy. The numerator E squared is
below the denominator one plus E squared. -/
theorem integratedDensityValue_lt_one (E : ℝ) :
    integratedDensityValue E < 1 := by
  unfold integratedDensityValue
  have hden : 0 < 1 + E ^ 2 := by
    have hsq : 0 ≤ E ^ 2 := sq_nonneg E
    linarith
  rw [div_lt_one hden]
  linarith [sq_nonneg E]

end RandomOperators

#print axioms RandomOperators.eig_sum
#print axioms RandomOperators.eig_prod
#print axioms RandomOperators.eigMinus_le_eigPlus
#print axioms RandomOperators.radius_ge_hopping
#print axioms RandomOperators.radius_nonneg_abs
#print axioms RandomOperators.centre_mem_window
#print axioms RandomOperators.resolvent_identity
#print axioms RandomOperators.linearDisplacement_pos
#print axioms RandomOperators.linearDisplacement_scaling
#print axioms RandomOperators.diffusiveBound_nonneg
#print axioms RandomOperators.diffusiveBound_at_zero
#print axioms RandomOperators.integratedDensityValue_nonneg
#print axioms RandomOperators.integratedDensityValue_lt_one
