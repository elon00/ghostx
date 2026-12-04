-- Grounded in ghostx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ghostxUnitCostWei : Nat := 1
def ghostxMaxCap : Nat := 10000
def ghostxDecimals : Nat := 9
inductive GhostxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
