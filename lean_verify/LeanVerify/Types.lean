-- Grounded in axion (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def axionUnitCostWei : Nat := 1
def axionMaxCap : Nat := 10000
def axionDecimals : Nat := 9
inductive AxionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
