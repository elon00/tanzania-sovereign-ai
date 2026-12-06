import LeanVerify.Invariants
namespace LeanVerify
theorem tanzania_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : tanzania_sovereign_aiExecute st n c sig = none := by
  simp [tanzania_sovereign_aiExecute, hP]

theorem tanzania_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    tanzania_sovereign_aiExecute st n c false = none := by
  simp [tanzania_sovereign_aiExecute]

theorem tanzania_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : tanzania_sovereign_aiExecute st n c sig = none := by
  unfold tanzania_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
