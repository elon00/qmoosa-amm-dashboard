import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_amm_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_amm_dashboardMint st amt val = none := by
  simp [qmoosa_amm_dashboardMint, hLock]

theorem qmoosa_amm_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_amm_dashboardUnitCostWei) : qmoosa_amm_dashboardMint st amt val = none := by
  unfold qmoosa_amm_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_amm_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_amm_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_amm_dashboardAcceptOwner]
end LeanVerify
