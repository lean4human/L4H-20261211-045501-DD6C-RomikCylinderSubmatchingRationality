import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (k : ℕ) (partner : Fin (2 * k) → Fin (2 * k)),
    Function.Involutive partner →
    (∀ i, partner i ≠ i) →
    (¬ ∃ a b c d : Fin (2 * k),
      a < b ∧ b < c ∧ c < d ∧ partner a = c ∧ partner b = d) →
    ∃ Q : Polynomial ℚ,
      Q ≠ 0 ∧
      Q.natDegree = k * (k + 1) ∧
      (∀ j : ℕ, Q.coeff (2 * j + 1) = 0) ∧
      (∀ j : ℕ, ∃ (a : ℤ) (e : ℕ), Q.coeff j = (a : ℚ) / (2 : ℚ) ^ e) ∧
      ∀ (N : ℕ), 1 ≤ N → ∀ (fits : k ≤ N),
        let boundary : Fin (2 * k) → Fin (2 * N) :=
          Fin.castLE (Nat.mul_le_mul_left 2 fits)
        -- A height index h counts the bottom h + 1 rows, starting at row zero.
        let prefixProbability : ℕ → ℝ := fun h =>
          let Plaquette := Fin (2 * N) × Fin (h + 1)
          -- The four ports are north, east, south and west in that order.
          let Port := Plaquette × Fin 4
          let bottom : Fin (2 * k) → Port := fun i => ((boundary i, 0), 2)
          let occurs : (Plaquette → Bool) → Prop := fun ω =>
            let inside : Port → Port → Prop := fun u v =>
              u.1 = v.1 ∧
                (if ω u.1 = true then
                  (u.2 = 0 ∧ v.2 = 1) ∨ (u.2 = 2 ∧ v.2 = 3)
                else
                  (u.2 = 0 ∧ v.2 = 3) ∨ (u.2 = 1 ∧ v.2 = 2))
            let east : Port → Port → Prop := fun u v =>
              u.2 = 1 ∧ v.2 = 3 ∧ u.1.2 = v.1.2 ∧
                (u.1.1.val + 1) % (2 * N) = v.1.1.val
            let north : Port → Port → Prop := fun u v =>
              u.2 = 0 ∧ v.2 = 2 ∧ u.1.1 = v.1.1 ∧ u.1.2.val + 1 = v.1.2.val
            let forward : Port → Port → Prop :=
              fun u v => inside u v ∨ east u v ∨ north u v
            let adjacent : Port → Port → Prop := fun u v => forward u v ∨ forward v u
            ∀ i, Relation.ReflTransGen adjacent (bottom i) (bottom (partner i))
          let configurations : Finset (Plaquette → Bool) := Finset.univ
          ((configurations.filter occurs).card : ℝ) / (configurations.card : ℝ)
        let denominator : ℚ := (Finset.Icc 1 k).prod fun j =>
          (4 * (N : ℚ) ^ 2 - (j : ℚ) ^ 2) ^ (k + 1 - j)
        Filter.Tendsto prefixProbability Filter.atTop
          (nhds ((Q.eval (N : ℚ) / denominator : ℚ) : ℝ))
