-- Grounded in clupea-schooling-nodes (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clupea_schooling_nodesUnitCostWei : Nat := 100000
def clupea_schooling_nodesMaxCap : Nat := 10000
def clupea_schooling_nodesDecimals : Nat := 18
inductive ClupeaSchoolingNodesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
