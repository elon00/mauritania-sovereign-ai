import LeanVerify.Invariants
namespace LeanVerify
theorem mauritania_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mauritania_sovereign_aiExecute st n c sig = none := by
  simp [mauritania_sovereign_aiExecute, hP]

theorem mauritania_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mauritania_sovereign_aiExecute st n c false = none := by
  simp [mauritania_sovereign_aiExecute]

theorem mauritania_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mauritania_sovereign_aiExecute st n c sig = none := by
  unfold mauritania_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
