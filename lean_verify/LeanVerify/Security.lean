import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosashield_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosashieldExecute st n c sig = none := by
  simp [qmoosashieldExecute, hP]

theorem qmoosashield_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosashieldExecute st n c false = none := by
  simp [qmoosashieldExecute]

theorem qmoosashield_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosashieldExecute st n c sig = none := by
  unfold qmoosashieldExecute
  rw [hSeen]
  simp
end LeanVerify
