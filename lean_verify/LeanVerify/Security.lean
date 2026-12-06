import LeanVerify.Invariants
namespace LeanVerify
theorem clupea_schooling_nodes_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clupea_schooling_nodesMint st amt val = none := by
  simp [clupea_schooling_nodesMint, hLock]

theorem clupea_schooling_nodes_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clupea_schooling_nodesUnitCostWei) : clupea_schooling_nodesMint st amt val = none := by
  unfold clupea_schooling_nodesMint
  simp [Nat.not_le_of_lt hUnder]

theorem clupea_schooling_nodes_zero_owner_rejected (st : ContractState) :
    clupea_schooling_nodesAcceptOwner st 0 = none := by
  simp [clupea_schooling_nodesAcceptOwner]
end LeanVerify
