import LeanVerify.Invariants
namespace LeanVerify
theorem orbita_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : orbitaMint st amt val = none := by
  simp [orbitaMint, hLock]

theorem orbita_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * orbitaUnitCostWei) : orbitaMint st amt val = none := by
  unfold orbitaMint
  simp [Nat.not_le_of_lt hUnder]

theorem orbita_zero_owner_rejected (st : ContractState) :
    orbitaAcceptOwner st 0 = none := by
  simp [orbitaAcceptOwner]
end LeanVerify
