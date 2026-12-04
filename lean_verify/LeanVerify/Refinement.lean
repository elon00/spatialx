import LeanVerify.Correctness
namespace LeanVerify
def spatialxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spatialxMint spatialxInit 2 (2 * spatialxUnitCostWei)).isSome = true := by decide
example : spatialxMint { spatialxInit with locked := 2 } 1 spatialxUnitCostWei = none := by decide
example : spatialxAcceptOwner spatialxInit 0 = none := by decide
end LeanVerify
