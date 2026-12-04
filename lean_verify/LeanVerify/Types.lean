-- Grounded in orbita (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def orbitaUnitCostWei : Nat := 100000
def orbitaMaxCap : Nat := 10000
def orbitaDecimals : Nat := 18
inductive OrbitaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
