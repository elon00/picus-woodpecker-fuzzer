import LeanVerify.Correctness
namespace LeanVerify
def picus_woodpecker_fuzzerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (picus_woodpecker_fuzzerMint picus_woodpecker_fuzzerInit 2 (2 * picus_woodpecker_fuzzerUnitCostWei)).isSome = true := by decide
example : picus_woodpecker_fuzzerMint { picus_woodpecker_fuzzerInit with locked := 2 } 1 picus_woodpecker_fuzzerUnitCostWei = none := by decide
example : picus_woodpecker_fuzzerAcceptOwner picus_woodpecker_fuzzerInit 0 = none := by decide
end LeanVerify
