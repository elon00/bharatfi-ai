import LeanVerify.Invariants
namespace LeanVerify
theorem bharatfi_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bharatfi_aiExecute st n c sig = none := by
  simp [bharatfi_aiExecute, hP]

theorem bharatfi_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bharatfi_aiExecute st n c false = none := by
  simp [bharatfi_aiExecute]

theorem bharatfi_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bharatfi_aiExecute st n c sig = none := by
  unfold bharatfi_aiExecute
  rw [hSeen]
  simp
end LeanVerify
