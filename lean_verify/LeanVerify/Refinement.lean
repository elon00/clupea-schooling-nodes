import LeanVerify.Correctness
namespace LeanVerify
def clupea_schooling_nodesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (clupea_schooling_nodesMint clupea_schooling_nodesInit 2 (2 * clupea_schooling_nodesUnitCostWei)).isSome = true := by decide
example : clupea_schooling_nodesMint { clupea_schooling_nodesInit with locked := 2 } 1 clupea_schooling_nodesUnitCostWei = none := by decide
example : clupea_schooling_nodesAcceptOwner clupea_schooling_nodesInit 0 = none := by decide
end LeanVerify
