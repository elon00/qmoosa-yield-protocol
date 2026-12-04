-- Grounded in qmoosa-yield-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_yield_protocolUnitCostWei : Nat := 100000
def qmoosa_yield_protocolMaxCap : Nat := 10000
def qmoosa_yield_protocolDecimals : Nat := 18
inductive QmoosaYieldProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
