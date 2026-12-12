import Target

private theorem next_value (n x y z : ℕ)
    (hx : oeisA104863 (n + 2) = x)
    (hy : oeisA104863 (n + 1) = y)
    (hb : z ^ 2 ≤ x ^ 2 + y ^ 2 ∧ x ^ 2 + y ^ 2 < (z + 1) ^ 2) :
    oeisA104863 (n + 3) = z := by
  change Nat.sqrt (oeisA104863 (n + 2) ^ 2 + oeisA104863 (n + 1) ^ 2) = z
  rw [hx, hy]
  exact (Nat.eq_sqrt'.2 hb).symm

private theorem value3 : oeisA104863 3 = 31 :=
  next_value 0 30 10 31 (by rfl) (by rfl) (by norm_num)
private theorem value4 : oeisA104863 4 = 43 :=
  next_value 1 31 30 43 value3 (by rfl) (by norm_num)
private theorem value5 : oeisA104863 5 = 53 :=
  next_value 2 43 31 53 value4 value3 (by norm_num)
private theorem value6 : oeisA104863 6 = 68 :=
  next_value 3 53 43 68 value5 value4 (by norm_num)
private theorem value7 : oeisA104863 7 = 86 :=
  next_value 4 68 53 86 value6 value5 (by norm_num)
private theorem value8 : oeisA104863 8 = 109 :=
  next_value 5 86 68 109 value7 value6 (by norm_num)
private theorem value9 : oeisA104863 9 = 138 :=
  next_value 6 109 86 138 value8 value7 (by norm_num)
private theorem value10 : oeisA104863 10 = 175 :=
  next_value 7 138 109 175 value9 value8 (by norm_num)
private theorem value11 : oeisA104863 11 = 222 :=
  next_value 8 175 138 222 value10 value9 (by norm_num)
private theorem value12 : oeisA104863 12 = 282 :=
  next_value 9 222 175 282 value11 value10 (by norm_num)
private theorem value13 : oeisA104863 13 = 358 :=
  next_value 10 282 222 358 value12 value11 (by norm_num)
private theorem value14 : oeisA104863 14 = 455 :=
  next_value 11 358 282 455 value13 value12 (by norm_num)
private theorem value15 : oeisA104863 15 = 578 :=
  next_value 12 455 358 578 value14 value13 (by norm_num)
private theorem value16 : oeisA104863 16 = 735 :=
  next_value 13 578 455 735 value15 value14 (by norm_num)
private theorem value17 : oeisA104863 17 = 935 :=
  next_value 14 735 578 935 value16 value15 (by norm_num)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hrec := h 17 (by decide)
  have hnum : (935 : ℕ) = 578 + 358 + 1 := calc
    935 = oeisA104863 17 := value17.symm
    _ = oeisA104863 (17 - 2) + oeisA104863 (17 - 4) + 1 := hrec
    _ = oeisA104863 15 + oeisA104863 (17 - 4) + 1 :=
      congrArg (fun x : ℕ => x + oeisA104863 (17 - 4) + 1)
        (congrArg oeisA104863 (by decide : (17 : ℕ) - 2 = 15))
    _ = oeisA104863 15 + oeisA104863 13 + 1 :=
      congrArg (fun x : ℕ => oeisA104863 15 + x + 1)
        (congrArg oeisA104863 (by decide : (17 : ℕ) - 4 = 13))
    _ = 578 + oeisA104863 13 + 1 :=
      congrArg (fun x : ℕ => x + oeisA104863 13 + 1) value15
    _ = 578 + 358 + 1 :=
      congrArg (fun x : ℕ => 578 + x + 1) value13
  norm_num at hnum
