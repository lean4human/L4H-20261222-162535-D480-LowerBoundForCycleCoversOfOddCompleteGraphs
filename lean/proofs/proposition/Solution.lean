import Target
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Tactic

open SimpleGraph

theorem wishpool_solution : wishpool_target_prop := by
  classical
  unfold wishpool_target_prop
  intro k m E hcycle hcover
  let V := Fin (2 * k + 1)
  have hsize (i : Fin m) : (E i).ncard ≤ 2 * k + 1 := by
    obtain ⟨v, w, hw, he⟩ := hcycle i
    rw [← he]
    have hpath := hw.isPath_dropLast.length_lt
    have hlength := w.length_dropLast_add_one hw.not_nil
    have hcard : w.edgeSet.ncard ≤ w.length := by
      rw [← w.coe_edges_toFinset, Set.ncard_coe_finset]
      exact (List.toFinset_card_le _).trans_eq w.length_edges
    simp only [Fintype.card_fin] at hpath
    omega
  have htotal : (⊤ : SimpleGraph V).edgeSet.ncard = (2 * k + 1) * k := by
    rw [← coe_edgeFinset, Set.ncard_coe_finset, card_edgeFinset_top_eq_card_choose_two]
    simp only [V, Fintype.card_fin, Nat.choose_two_right, Nat.add_sub_cancel]
    rw [show (2 * k + 1) * (2 * k) = ((2 * k + 1) * k) * 2 by ring, Nat.mul_div_cancel _ (by decide)]
  have hcover' : (⋃ i ∈ (Finset.univ : Finset (Fin m)), E i) = (⊤ : SimpleGraph V).edgeSet := by
    simpa using hcover
  have h := Finset.set_ncard_biUnion_le (Finset.univ : Finset (Fin m)) E
  rw [hcover', htotal] at h
  have hs := Finset.sum_le_sum (fun i (_ : i ∈ (Finset.univ : Finset (Fin m))) => hsize i)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hs
  exact (Nat.mul_le_mul_left_iff (by omega : 0 < 2 * k + 1)).mp
    (h.trans (hs.trans_eq (Nat.mul_comm _ _)))
