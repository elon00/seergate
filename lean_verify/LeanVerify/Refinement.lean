import LeanVerify.Correctness
namespace LeanVerify
def seergateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (seergateMint seergateInit 2 (2 * seergateUnitCostWei)).isSome = true := by decide
example : seergateMint { seergateInit with locked := 2 } 1 seergateUnitCostWei = none := by decide
example : seergateAcceptOwner seergateInit 0 = none := by decide
end LeanVerify
