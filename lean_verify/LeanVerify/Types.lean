-- Grounded in anvilx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anvilx_runUnitCostWei : Nat := 100000
def anvilx_runMaxCap : Nat := 10000
def anvilx_runDecimals : Nat := 18
inductive AnvilxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
