-- Grounded in helios-bright-audit (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def helios_bright_auditUnitCostWei : Nat := 100000
def helios_bright_auditMaxCap : Nat := 10000
def helios_bright_auditDecimals : Nat := 18
inductive HeliosBrightAuditErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
