import Mathlib

open Filter
open scoped Topology

abbrev fuksJin56528Blocks := ℝ × ℝ × ℝ

noncomputable def fuksJin56528Divisor01 (p : ℝ) (b : fuksJin56528Blocks) : ℝ := 1 - p - b.1

noncomputable def fuksJin56528Divisor11 (p : ℝ) (b : fuksJin56528Blocks) : ℝ := b.1 - 1 + 2 * p

noncomputable def fuksJin56528Bayes (num den : ℝ) : ℝ := if den = 0 then 0 else num / den

noncomputable def fuksJin56528Term0010 (p : ℝ) (b : fuksJin56528Blocks) : ℝ :=
  fuksJin56528Bayes ((b.1 - b.2.1) * b.2.2) (fuksJin56528Divisor01 p b)

noncomputable def fuksJin56528Term0100 (p : ℝ) (b : fuksJin56528Blocks) : ℝ :=
  fuksJin56528Bayes (b.2.2 * (b.1 - b.2.1)) (fuksJin56528Divisor01 p b)

noncomputable def fuksJin56528Term00110 (p : ℝ) (b : fuksJin56528Blocks) : ℝ :=
  let w := 1 - p - b.1 - b.2.2
  fuksJin56528Bayes ((b.1 - b.2.1) * w * w) (fuksJin56528Divisor01 p b * fuksJin56528Divisor11 p b)

noncomputable def fuksJin56528Term001100 (p : ℝ) (b : fuksJin56528Blocks) : ℝ :=
  let w := 1 - p - b.1 - b.2.2
  fuksJin56528Bayes ((b.1 - b.2.1) * w * w * (b.1 - b.2.1))
    (fuksJin56528Divisor01 p b * fuksJin56528Divisor11 p b * fuksJin56528Divisor01 p b)

noncomputable def fuksJin56528Eq17 (p : ℝ) (b : fuksJin56528Blocks) : fuksJin56528Blocks :=
  let c := p * (1 - p)^4
  (b.1 - c + fuksJin56528Term0010 p b, b.2.1 - c + fuksJin56528Term0010 p b,
    2 * c - fuksJin56528Term0100 p b + b.2.2 - fuksJin56528Term0010 p b + fuksJin56528Term00110 p b - fuksJin56528Term001100 p b)

noncomputable def fuksJin56528Eq19 (p : ℝ) (b : fuksJin56528Blocks) : fuksJin56528Blocks :=
  let (x, y, z) := b
  let q := 1 - p
  (x - p * q^4 + (x - y) * z / (q - x),
   y - p * q^4 + (x - y) * z / (q - x),
   2 * p * q^4 - 2 * (x - y) * z / (q - x) + z +
     (x - y) * (q - x - z)^2 / ((q - x) * (x - 1 + 2 * p)) -
     (x - y)^2 * (q - x - z)^2 / ((q - x)^2 * (x - 1 + 2 * p)))

noncomputable def fuksJin56528Initial (p : ℝ) : fuksJin56528Blocks := ((1 - p)^2, (1 - p)^3, p * (1 - p)^2)

noncomputable def fuksJin56528Target (p : ℝ) : fuksJin56528Blocks :=
  (1 - p - p * (1 - p)^2, 1 - p - 2 * p * (1 - p)^2, p * (1 - p)^4)

noncomputable def fuksJin56528Orbit (p : ℝ) : ℕ → fuksJin56528Blocks
  | 0 => fuksJin56528Initial p
  | n + 1 => fuksJin56528Eq17 p (fuksJin56528Orbit p n)

def wishpool_target_prop : Prop :=
  ∀ p ∈ Set.Icc (0 : ℝ) 1,
    Tendsto (fuksJin56528Orbit p) atTop (𝓝 (fuksJin56528Target p)) ∧
      (0 < p → p < 1 → ∀ n : ℕ,
        0 < fuksJin56528Divisor01 p (fuksJin56528Orbit p n) ∧
        0 < fuksJin56528Divisor11 p (fuksJin56528Orbit p n) ∧
        fuksJin56528Orbit p (n + 1) = fuksJin56528Eq19 p (fuksJin56528Orbit p n))
