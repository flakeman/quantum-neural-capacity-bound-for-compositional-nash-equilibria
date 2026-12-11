import Lean

namespace CompositionalSignaling

theorem equilibrium_capacity {Strategy : Type}
    (benefit cost : Strategy → Nat) (current deviation : Strategy)
    (m n q c r quantumLabels contextStates epsilon : Nat)
    (hQuantum : quantumLabels ≤ 2 ^ q)
    (hContext : contextStates ≤ 2 ^ c)
    (hCoverage : benefit current ≤ (quantumLabels * contextStates) * r)
    (hDeviation : m * n ≤ benefit deviation)
    (hEquilibrium : ∀ action : Strategy,
      benefit action + cost current ≤ benefit current + cost action + epsilon) :
    m * n + cost current ≤ (2 ^ q * 2 ^ c) * r + cost deviation + epsilon := by
  calc
    m * n + cost current ≤ benefit deviation + cost current :=
      Nat.add_le_add hDeviation (Nat.le_refl (cost current))
    _ ≤ benefit current + cost deviation + epsilon := hEquilibrium deviation
    _ ≤ (quantumLabels * contextStates) * r + cost deviation + epsilon :=
      Nat.add_le_add (Nat.add_le_add hCoverage (Nat.le_refl (cost deviation)))
        (Nat.le_refl epsilon)
    _ ≤ (2 ^ q * 2 ^ c) * r + cost deviation + epsilon :=
      Nat.add_le_add
        (Nat.add_le_add
          (Nat.mul_le_mul (Nat.mul_le_mul hQuantum hContext) (Nat.le_refl r))
          (Nat.le_refl (cost deviation)))
        (Nat.le_refl epsilon)

end CompositionalSignaling
