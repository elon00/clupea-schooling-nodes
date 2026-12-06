import LeanVerify.State
namespace LeanVerify
def clupea_schooling_nodesMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * clupea_schooling_nodesUnitCostWei then none
  else if st.totalSupply + amount > clupea_schooling_nodesMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def clupea_schooling_nodesAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
