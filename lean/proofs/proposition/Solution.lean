-- trureturing-ref: 56ced393df294cd6700b4ce4ba452237fab76d70
import Target
import D5.S3.Combinatorics.OrderedTrees.BuiQuestionOneRefutation

open D5.S3.Combinatorics.OrderedTrees.BuiQuestionOneRefutation (claim result)

private theorem upstream_claim_of_target (h : wishpool_target_prop) : claim := by
  unfold wishpool_target_prop at h
  unfold claim
  intro d c s hd hs hc
  obtain ⟨g, rate, hmax, hlimit, hbounds⟩ := h d c s hd hs hc
  refine ⟨g, rate, ?_, hlimit, hbounds⟩
  intro n hn
  have hgreatest := hmax n hn
  refine ⟨?_, ?_⟩
  · obtain ⟨t, ht, k, hvalue⟩ := hgreatest.1
    refine ⟨t, ht, k, ?_⟩
    rw [← hvalue]
    clear ht hvalue
    induction t generalizing k with
    | nil => rfl
    | node _ left right ihLeft ihRight =>
      change (∑ i : Fin d, ∑ j : Fin d, c k i j * _ * _) =
        (∑ i : Fin d, ∑ j : Fin d, c k i j * _ * _)
      simp only [ihLeft, ihRight]
  · intro v hv
    apply hgreatest.2
    obtain ⟨t, ht, k, hvalue⟩ := hv
    refine ⟨t, ht, k, ?_⟩
    rw [← hvalue]
    clear ht hvalue
    induction t generalizing k with
    | nil => rfl
    | node _ left right ihLeft ihRight =>
      change (∑ i : Fin d, ∑ j : Fin d, c k i j * _ * _) =
        (∑ i : Fin d, ∑ j : Fin d, c k i j * _ * _)
      simp only [ihLeft, ihRight]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact result (upstream_claim_of_target h)
