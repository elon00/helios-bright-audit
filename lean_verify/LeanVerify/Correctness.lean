import LeanVerify.Security
namespace LeanVerify
theorem helios_bright_audit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : helios_bright_auditMint st amt val = some st') :
    st'.totalSupply <= helios_bright_auditMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold helios_bright_auditMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem helios_bright_audit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : helios_bright_auditMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold helios_bright_auditMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
