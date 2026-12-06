import LeanVerify.Correctness
namespace LeanVerify
def helios_bright_auditInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (helios_bright_auditMint helios_bright_auditInit 2 (2 * helios_bright_auditUnitCostWei)).isSome = true := by decide
example : helios_bright_auditMint { helios_bright_auditInit with locked := 2 } 1 helios_bright_auditUnitCostWei = none := by decide
example : helios_bright_auditAcceptOwner helios_bright_auditInit 0 = none := by decide
end LeanVerify
