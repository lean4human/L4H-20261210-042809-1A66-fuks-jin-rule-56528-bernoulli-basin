-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.FuksJinRule56528

private theorem fuksJin56528Orbit_eq (p : ℝ) (n : ℕ) :
    fuksJin56528Orbit p n = D5.S3.StatisticalMechanics.CellularAutomata.FuksJinRule56528.orbit p n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [fuksJin56528Orbit, D5.S3.StatisticalMechanics.CellularAutomata.FuksJinRule56528.orbit, ih] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp
  obtain ⟨hlim, hb⟩ := D5.S3.StatisticalMechanics.CellularAutomata.FuksJinRule56528.result p hp
  have ho : fuksJin56528Orbit p = D5.S3.StatisticalMechanics.CellularAutomata.FuksJinRule56528.orbit p :=
    funext (fuksJin56528Orbit_eq p)
  refine ⟨?_, ?_⟩
  · rw [ho]
    exact hlim
  · intro hp0 hp1 n
    obtain ⟨_, _, h01, h11, hrec, _⟩ := (hb hp0 hp1).2.2 n
    have hq : 0 < 1 - p := sub_pos.mpr hp1
    have hden : 0 < 1 + (1 - p) := by linarith
    rw [ho]
    refine ⟨?_, ?_, ?_⟩
    · exact (mul_pos hp0 (pow_pos hq 2)).trans_le h01
    · exact (div_pos (pow_pos hp0 2) hden).trans_le h11
    · exact hrec
