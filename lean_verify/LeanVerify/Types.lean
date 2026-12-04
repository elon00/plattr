-- Grounded in plattr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def plattrUnitCostWei : Nat := 1
def plattrMaxCap : Nat := 10000
def plattrDecimals : Nat := 9
inductive PlattrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
