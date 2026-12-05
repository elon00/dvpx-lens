-- Grounded in dvpx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dvpx_lensUnitCostWei : Nat := 100000
def dvpx_lensMaxCap : Nat := 10000
def dvpx_lensDecimals : Nat := 18
inductive DvpxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
