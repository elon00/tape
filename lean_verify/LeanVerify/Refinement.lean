import LeanVerify.Correctness
namespace LeanVerify
def tapeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tapeMint tapeInit 2 (2 * tapeUnitCostWei)).isSome = true := by decide
example : tapeMint { tapeInit with locked := 2 } 1 tapeUnitCostWei = none := by decide
example : tapeAcceptOwner tapeInit 0 = none := by decide
end LeanVerify
