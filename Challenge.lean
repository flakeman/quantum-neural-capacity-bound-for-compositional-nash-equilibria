import Lean

namespace CompositionalSignalingChallenge

-- Prove the proposition below using only Lean core.
-- The definition is a standalone statement of the exercise.
def EquilibriumCapacity : Prop :=
  ∀ (Strategy : Type) (benefit cost : Strategy → Nat) (current deviation : Strategy)
    (m n q c r quantumLabels contextStates epsilon : Nat),
    quantumLabels ≤ 2 ^ q →
    contextStates ≤ 2 ^ c →
    benefit current ≤ (quantumLabels * contextStates) * r →
    m * n ≤ benefit deviation →
    (∀ action : Strategy,
      benefit action + cost current ≤ benefit current + cost action + epsilon) →
    m * n + cost current ≤ (2 ^ q * 2 ^ c) * r + cost deviation + epsilon

end CompositionalSignalingChallenge
