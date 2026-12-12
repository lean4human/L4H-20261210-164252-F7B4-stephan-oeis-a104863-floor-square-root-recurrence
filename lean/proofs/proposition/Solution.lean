import Target

private theorem next_value (n x y z : ℕ)
    (hx : oeisA104863 (n + 2) = x)
    (hy : oeisA104863 (n + 1) = y)
    (hb : z ^ 2 ≤ x ^ 2 + y ^ 2 ∧ x ^ 2 + y ^ 2 < (z + 1) ^ 2) :
    oeisA104863 (n + 3) = z := by
  change Nat.sqrt (oeisA104863 (n + 2) ^ 2 + oeisA104863 (n + 1) ^ 2) = z
  rw [hx, hy]
  exact (Nat.eq_sqrt'.2 hb).symm

set_option maxRecDepth 4096 in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have h3 : oeisA104863 3 = 31 :=
    next_value 0 30 10 31 (by rfl) (by rfl) (by norm_num)
  have h4 : oeisA104863 4 = 43 :=
    next_value 1 31 30 43 h3 (by rfl) (by norm_num)
  have h5 : oeisA104863 5 = 53 :=
    next_value 2 43 31 53 h4 h3 (by norm_num)
  have h6 : oeisA104863 6 = 68 :=
    next_value 3 53 43 68 h5 h4 (by norm_num)
  have h7 : oeisA104863 7 = 86 :=
    next_value 4 68 53 86 h6 h5 (by norm_num)
  have h8 : oeisA104863 8 = 109 :=
    next_value 5 86 68 109 h7 h6 (by norm_num)
  have h9 : oeisA104863 9 = 138 :=
    next_value 6 109 86 138 h8 h7 (by norm_num)
  have h10 : oeisA104863 10 = 175 :=
    next_value 7 138 109 175 h9 h8 (by norm_num)
  have h11 : oeisA104863 11 = 222 :=
    next_value 8 175 138 222 h10 h9 (by norm_num)
  have h12 : oeisA104863 12 = 282 :=
    next_value 9 222 175 282 h11 h10 (by norm_num)
  have h13 : oeisA104863 13 = 358 :=
    next_value 10 282 222 358 h12 h11 (by norm_num)
  have h14 : oeisA104863 14 = 455 :=
    next_value 11 358 282 455 h13 h12 (by norm_num)
  have h15 : oeisA104863 15 = 578 :=
    next_value 12 455 358 578 h14 h13 (by norm_num)
  have h16 : oeisA104863 16 = 735 :=
    next_value 13 578 455 735 h15 h14 (by norm_num)
  have h17 : oeisA104863 17 = 935 :=
    next_value 14 735 578 935 h16 h15 (by norm_num)
  intro h
  have hrec := h 17 (by decide)
  change oeisA104863 17 = oeisA104863 15 + oeisA104863 13 + 1 at hrec
  rw [h17, h15, h13] at hrec
  norm_num at hrec
