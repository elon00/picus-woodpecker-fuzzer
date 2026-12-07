import LeanVerify.Invariants
namespace LeanVerify
theorem picus_woodpecker_fuzzer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : picus_woodpecker_fuzzerMint st amt val = none := by
  simp [picus_woodpecker_fuzzerMint, hLock]

theorem picus_woodpecker_fuzzer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * picus_woodpecker_fuzzerUnitCostWei) : picus_woodpecker_fuzzerMint st amt val = none := by
  unfold picus_woodpecker_fuzzerMint
  simp [Nat.not_le_of_lt hUnder]

theorem picus_woodpecker_fuzzer_zero_owner_rejected (st : ContractState) :
    picus_woodpecker_fuzzerAcceptOwner st 0 = none := by
  simp [picus_woodpecker_fuzzerAcceptOwner]
end LeanVerify
