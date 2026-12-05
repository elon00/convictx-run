-- Grounded in convictx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def convictx_runUnitCostWei : Nat := 100000
def convictx_runMaxCap : Nat := 10000
def convictx_runDecimals : Nat := 18
inductive ConvictxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
