import LeanVerify.Invariants
namespace LeanVerify
theorem meditrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : meditrust_aiExecute st n c sig = none := by
  simp [meditrust_aiExecute, hP]

theorem meditrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    meditrust_aiExecute st n c false = none := by
  simp [meditrust_aiExecute]

theorem meditrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : meditrust_aiExecute st n c sig = none := by
  unfold meditrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
