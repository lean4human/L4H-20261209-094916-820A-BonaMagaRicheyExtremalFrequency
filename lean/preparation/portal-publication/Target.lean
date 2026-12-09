import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Topology.Instances.Real.Lemmas

open Filter
open scoped BigOperators Topology

/-- Each length-`n` binary word is the list of values of a function on `Fin n`. -/
def bmrBinaryWords (n : ℕ) : Finset (List Bool) :=
  (Finset.univ : Finset (Fin n → Bool)).image List.ofFn

/-- Length-`n` words with no contiguous occurrence of `w` (Definition 2.1). -/
def bmrAvoidingWords (w : List Bool) (n : ℕ) : Finset (List Bool) :=
  (bmrBinaryWords n).filter fun u => ¬ w <:+: u

/-- The mean fraction of ones in the avoiding words (Definition 2.4).
The totalized value at zero does not affect the limit at infinity. -/
noncomputable def bmrFrequency (w : List Bool) (n : ℕ) : ℝ :=
  (∑ u ∈ bmrAvoidingWords w n, (u.count true : ℝ)) /
    ((n : ℝ) * (bmrAvoidingWords w n).card)

/-- For positive `k`, one followed by `k - 1` zeroes. -/
def bmrProposedWord (k : ℕ) : List Bool :=
  true :: List.replicate (k - 1) false

/-- The candidate and every same-length competitor have limits, and the
candidate's limit is at least that of each competitor. -/
def bmrMaximizesFrequency (k : ℕ) (u : List Bool) : Prop :=
  u.length = k ∧ ∃ r : ℝ, Tendsto (bmrFrequency u) atTop (𝓝 r) ∧
    ∀ v : List Bool, v.length = k →
      ∃ s : ℝ, Tendsto (bmrFrequency v) atTop (𝓝 s) ∧ s ≤ r

/-- Bóna, Maga and Richey, arXiv:2606.06655v2, §5.3, opening sentence. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    bmrMaximizesFrequency k (bmrProposedWord k) ∧
      bmrMaximizesFrequency k (bmrProposedWord k).reverse
