import LeanVerify.Transitions
namespace LeanVerify
def helios_bright_auditSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= helios_bright_auditMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
