import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod

open scoped BigOperators

def validOutcomeDistribution {Ω : Type} [Fintype Ω] (p : Ω → ℝ) : Prop :=
  (∀ s, 0 ≤ p s) ∧ (∑ s, p s) = 1

def perfectlyPredictable {Ω : Type} (p : Ω → ℝ) : Prop :=
  ∀ s, p s = 0 ∨ p s = 1

def pairRow (P : Bool × Bool → ℝ) (a : Bool) : ℝ := ∑ b : Bool, P (a,b)
def pairColumn (P : Bool × Bool → ℝ) (b : Bool) : ℝ := ∑ a : Bool, P (a,b)
def outcomeSign (b : Bool) : ℝ := if b then 1 else -1
def pairCorrelation (P : Bool × Bool → ℝ) : ℝ :=
  ∑ ab : Bool × Bool, outcomeSign ab.1 * outcomeSign ab.2 * P ab

def wishpool_target_prop : Prop :=
  ∀ (p12 p13 p23 : Bool × Bool → ℝ) (p1 p2 p3 : Bool → ℝ),
    validOutcomeDistribution p12 → validOutcomeDistribution p13 → validOutcomeDistribution p23 →
    perfectlyPredictable p12 → perfectlyPredictable p13 → perfectlyPredictable p23 →
    (∀ a, pairRow p12 a = p1 a) → (∀ a, pairRow p13 a = p1 a) →
    (∀ b, pairColumn p12 b = p2 b) → (∀ b, pairRow p23 b = p2 b) →
    (∀ c, pairColumn p13 c = p3 c) → (∀ c, pairColumn p23 c = p3 c) →
    (∀ a b, p12 (a,b) = p1 a * p2 b) ∧
    (∀ a c, p13 (a,c) = p1 a * p3 c) ∧
    (∀ b c, p23 (b,c) = p2 b * p3 c) ∧
    pairCorrelation p12 + pairCorrelation p23 - pairCorrelation p13 ≤ 1
