-- Grounded in delphi-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphi_gateUnitCostWei : Nat := 100000
def delphi_gateMaxCap : Nat := 10000
def delphi_gateDecimals : Nat := 18
inductive DelphiGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
