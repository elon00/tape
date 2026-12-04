import LeanVerify.Invariants
namespace LeanVerify
theorem tape_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tapeMint st amt val = none := by
  simp [tapeMint, hLock]

theorem tape_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tapeUnitCostWei) : tapeMint st amt val = none := by
  unfold tapeMint
  simp [Nat.not_le_of_lt hUnder]

theorem tape_zero_owner_rejected (st : ContractState) :
    tapeAcceptOwner st 0 = none := by
  simp [tapeAcceptOwner]
end LeanVerify
