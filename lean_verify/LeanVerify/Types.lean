-- Grounded in chainz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chainzUnitCostWei : Nat := 1
def chainzMaxCap : Nat := 10000
def chainzDecimals : Nat := 9
inductive ChainzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
