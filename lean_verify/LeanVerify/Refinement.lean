import LeanVerify.Correctness
namespace LeanVerify
def plonky_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plonky_gateMint plonky_gateInit 2 (2 * plonky_gateUnitCostWei)).isSome = true := by decide
example : plonky_gateMint { plonky_gateInit with locked := 2 } 1 plonky_gateUnitCostWei = none := by decide
example : plonky_gateAcceptOwner plonky_gateInit 0 = none := by decide
end LeanVerify
