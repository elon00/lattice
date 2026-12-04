import LeanVerify.Invariants
namespace LeanVerify
theorem lattice_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : latticeMint st amt val = none := by
  simp [latticeMint, hLock]

theorem lattice_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * latticeUnitCostWei) : latticeMint st amt val = none := by
  unfold latticeMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattice_zero_owner_rejected (st : ContractState) :
    latticeAcceptOwner st 0 = none := by
  simp [latticeAcceptOwner]
end LeanVerify
