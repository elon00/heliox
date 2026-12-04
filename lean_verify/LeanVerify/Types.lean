-- Grounded in heliox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def helioxUnitCostWei : Nat := 1
def helioxMaxCap : Nat := 10000
def helioxDecimals : Nat := 9
inductive HelioxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
