-- Grounded in lattice (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def latticeUnitCostWei : Nat := 100000
def latticeMaxCap : Nat := 10000
def latticeDecimals : Nat := 18
inductive LatticeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
