import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_amm_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_amm_dashboardMint qmoosa_amm_dashboardInit 2 (2 * qmoosa_amm_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_amm_dashboardMint { qmoosa_amm_dashboardInit with locked := 2 } 1 qmoosa_amm_dashboardUnitCostWei = none := by decide
example : qmoosa_amm_dashboardAcceptOwner qmoosa_amm_dashboardInit 0 = none := by decide
end LeanVerify
