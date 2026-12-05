-- Grounded in tape (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tapeUnitCostWei : Nat := 1
def tapeMaxCap : Nat := 10000
def tapeDecimals : Nat := 9
inductive TapeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
