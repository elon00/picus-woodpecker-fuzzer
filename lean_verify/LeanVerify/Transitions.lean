import LeanVerify.State
namespace LeanVerify
def picus_woodpecker_fuzzerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * picus_woodpecker_fuzzerUnitCostWei then none
  else if st.totalSupply + amount > picus_woodpecker_fuzzerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def picus_woodpecker_fuzzerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
