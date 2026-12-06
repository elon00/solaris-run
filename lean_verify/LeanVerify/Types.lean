-- Grounded in solaris-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solaris_runUnitCostWei : Nat := 100000
def solaris_runMaxCap : Nat := 10000
def solaris_runDecimals : Nat := 18
inductive SolarisRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
