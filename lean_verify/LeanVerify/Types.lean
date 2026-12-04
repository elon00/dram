-- Grounded in dram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dramUnitCostWei : Nat := 1
def dramMaxCap : Nat := 10000
def dramDecimals : Nat := 9
inductive DramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
