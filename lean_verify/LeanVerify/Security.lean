import LeanVerify.Invariants
namespace LeanVerify
theorem helios_bright_audit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : helios_bright_auditMint st amt val = none := by
  simp [helios_bright_auditMint, hLock]

theorem helios_bright_audit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * helios_bright_auditUnitCostWei) : helios_bright_auditMint st amt val = none := by
  unfold helios_bright_auditMint
  simp [Nat.not_le_of_lt hUnder]

theorem helios_bright_audit_zero_owner_rejected (st : ContractState) :
    helios_bright_auditAcceptOwner st 0 = none := by
  simp [helios_bright_auditAcceptOwner]
end LeanVerify
