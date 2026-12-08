import Target

private theorem fishburn_count_at_six :
    EggeFishburnTenSixteen.fishburnCount 6 [[2, 4, 3, 1], [3, 2, 4, 1]] = 79 := by
  decide +kernel

private theorem classical_count_at_five :
    EggeFishburnTenSixteen.classicalCount 5 [[2, 4, 1, 3], [3, 4, 1, 2], [2, 1, 4, 3]] = 77 := by
  decide +kernel

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h6 := h 6 (by decide)
  rw [fishburn_count_at_six, classical_count_at_five] at h6
  exact (by decide : (79 : ℕ) ≠ 77) h6
