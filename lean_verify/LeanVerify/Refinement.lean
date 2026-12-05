import LeanVerify.Correctness
namespace LeanVerify
def dvpx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dvpx_lensMint dvpx_lensInit 2 (2 * dvpx_lensUnitCostWei)).isSome = true := by decide
example : dvpx_lensMint { dvpx_lensInit with locked := 2 } 1 dvpx_lensUnitCostWei = none := by decide
example : dvpx_lensAcceptOwner dvpx_lensInit 0 = none := by decide
end LeanVerify
