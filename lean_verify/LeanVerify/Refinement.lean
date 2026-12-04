import LeanVerify.Correctness
namespace LeanVerify
def orbitaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (orbitaMint orbitaInit 2 (2 * orbitaUnitCostWei)).isSome = true := by decide
example : orbitaMint { orbitaInit with locked := 2 } 1 orbitaUnitCostWei = none := by decide
example : orbitaAcceptOwner orbitaInit 0 = none := by decide
end LeanVerify
