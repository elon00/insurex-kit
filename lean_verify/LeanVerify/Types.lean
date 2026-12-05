-- Grounded in insurex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def insurex_kitUnitCostWei : Nat := 100000
def insurex_kitMaxCap : Nat := 10000
def insurex_kitDecimals : Nat := 18
inductive InsurexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
