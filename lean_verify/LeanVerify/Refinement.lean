import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_yield_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_yield_protocolMint qmoosa_yield_protocolInit 2 (2 * qmoosa_yield_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_yield_protocolMint { qmoosa_yield_protocolInit with locked := 2 } 1 qmoosa_yield_protocolUnitCostWei = none := by decide
example : qmoosa_yield_protocolAcceptOwner qmoosa_yield_protocolInit 0 = none := by decide
end LeanVerify
