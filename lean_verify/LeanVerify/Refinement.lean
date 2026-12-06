import LeanVerify.Correctness
namespace LeanVerify
def torx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torx_gateMint torx_gateInit 2 (2 * torx_gateUnitCostWei)).isSome = true := by decide
example : torx_gateMint { torx_gateInit with locked := 2 } 1 torx_gateUnitCostWei = none := by decide
example : torx_gateAcceptOwner torx_gateInit 0 = none := by decide
end LeanVerify
