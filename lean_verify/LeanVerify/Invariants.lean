import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_amm_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_amm_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
