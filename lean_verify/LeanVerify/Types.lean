-- Grounded in seergate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seergateUnitCostWei : Nat := 100000
def seergateMaxCap : Nat := 10000
def seergateDecimals : Nat := 18
inductive SeergateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
