import LeanVerify.Invariants
namespace LeanVerify
theorem dominican_republic_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : dominican_republic_sovereign_aiExecute st n c sig = none := by
  simp [dominican_republic_sovereign_aiExecute, hP]

theorem dominican_republic_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    dominican_republic_sovereign_aiExecute st n c false = none := by
  simp [dominican_republic_sovereign_aiExecute]

theorem dominican_republic_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : dominican_republic_sovereign_aiExecute st n c sig = none := by
  unfold dominican_republic_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
