-- Grounded in torrx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def torrxUnitCostWei : Nat := 1
def torrxMaxCap : Nat := 10000
def torrxDecimals : Nat := 9
inductive TorrxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
