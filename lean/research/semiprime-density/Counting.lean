import Mathlib

theorem weighted_exception_bound {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
    (candidates exceptional : Finset ι) (factors : Finset κ)
    (contained : exceptional ⊆ candidates) (w : κ → ℝ)
    (nonnegative : ∀ r ∈ factors, 0 ≤ w r)
    (divides : ι → κ → Prop) [DecidableRel divides]
    (threshold : ℝ)
    (large : ∀ n ∈ exceptional, threshold ≤ ∑ r ∈ factors.filter (divides n), w r) :
    threshold * exceptional.card ≤
      ∑ r ∈ factors, w r * ((candidates.filter fun n => divides n r).card : ℝ) := by
  classical
  calc
    threshold * exceptional.card = ∑ n ∈ exceptional, threshold := by
      rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
    _ ≤ ∑ n ∈ exceptional, ∑ r ∈ factors.filter (divides n), w r :=
      Finset.sum_le_sum large
    _ ≤ ∑ n ∈ candidates, ∑ r ∈ factors.filter (divides n), w r :=
      Finset.sum_le_sum_of_subset_of_nonneg contained
        (fun n _ _ => Finset.sum_nonneg fun r hr => nonnegative r (Finset.mem_filter.mp hr).1)
    _ = ∑ r ∈ factors, w r * ((candidates.filter fun n => divides n r).card : ℝ) := by
      simp only [Finset.sum_filter]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun r _ => ?_
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]

#print axioms weighted_exception_bound
