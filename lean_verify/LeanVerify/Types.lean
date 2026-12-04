-- Grounded in spatialx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spatialxUnitCostWei : Nat := 100000
def spatialxMaxCap : Nat := 10000
def spatialxDecimals : Nat := 18
inductive SpatialxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
