-- Grounded in picus-woodpecker-fuzzer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def picus_woodpecker_fuzzerUnitCostWei : Nat := 100000
def picus_woodpecker_fuzzerMaxCap : Nat := 10000
def picus_woodpecker_fuzzerDecimals : Nat := 18
inductive PicusWoodpeckerFuzzerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
