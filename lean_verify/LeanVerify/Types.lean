-- Grounded in qmoosa-amm-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_amm_dashboardUnitCostWei : Nat := 100000
def qmoosa_amm_dashboardMaxCap : Nat := 10000
def qmoosa_amm_dashboardDecimals : Nat := 18
inductive QmoosaAmmDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
