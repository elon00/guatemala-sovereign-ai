import LeanVerify.Invariants
namespace LeanVerify
theorem guatemala_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : guatemala_sovereign_aiExecute st n c sig = none := by
  simp [guatemala_sovereign_aiExecute, hP]

theorem guatemala_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    guatemala_sovereign_aiExecute st n c false = none := by
  simp [guatemala_sovereign_aiExecute]

theorem guatemala_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : guatemala_sovereign_aiExecute st n c sig = none := by
  unfold guatemala_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
