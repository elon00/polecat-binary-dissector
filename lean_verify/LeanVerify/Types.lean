-- Grounded in polecat-binary-dissector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def polecat_binary_dissectorUnitCostWei : Nat := 100000
def polecat_binary_dissectorMaxCap : Nat := 10000
def polecat_binary_dissectorDecimals : Nat := 18
inductive PolecatBinaryDissectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
