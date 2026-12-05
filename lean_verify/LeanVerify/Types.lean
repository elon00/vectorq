-- Grounded in vectorq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vectorqUnitCostWei : Nat := 1
def vectorqMaxCap : Nat := 10000
def vectorqDecimals : Nat := 9
inductive VectorqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
