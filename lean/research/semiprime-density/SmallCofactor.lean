import Mathlib

theorem twice_five_factorials (p : ℕ) (h : 3 < p) :
    ∃ a : Fin 5 → ℕ,
      StrictMono a ∧ (∀ i, 1 ≤ a i) ∧ (∀ i, i.val + 1 = 5 → a i = 2 * p) ∧
      ∃ y : ℕ, (Finset.univ.prod fun i : Fin 5 => (a i).factorial) = y ^ 2 := by
  let a : Fin 5 → ℕ := ![2, p - 1, p, 2 * p - 1, 2 * p]
  have h1 : p - 1 + 1 = p := by omega
  have h2 : 2 * p - 1 + 1 = 2 * p := by omega
  have hf1 : p.factorial = p * (p - 1).factorial := by
    conv_lhs => rw [← h1]
    rw [Nat.factorial_succ, h1]
  have hf2 : (2 * p).factorial = 2 * p * (2 * p - 1).factorial := by
    conv_lhs => rw [← h2]
    rw [Nat.factorial_succ, h2]
  refine ⟨a, ?_, ?_, ?_, ⟨2 * p * (p - 1).factorial * (2 * p - 1).factorial, ?_⟩⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [a] <;> omega
  · intro i
    fin_cases i <;> simp [a] <;> omega
  · intro i hi
    fin_cases i <;> simp_all [a]
  · simp [a, Fin.prod_univ_succ, hf1, hf2]
    ring

#print axioms twice_five_factorials
