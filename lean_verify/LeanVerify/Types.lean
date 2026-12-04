-- Grounded in bloom (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bloomUnitCostWei : Nat := 1
def bloomMaxCap : Nat := 10000
def bloomDecimals : Nat := 9
inductive BloomErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
