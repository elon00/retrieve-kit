import LeanVerify.Invariants
namespace LeanVerify
theorem retrieve_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retrieve_kitMint st amt val = none := by
  simp [retrieve_kitMint, hLock]

theorem retrieve_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retrieve_kitUnitCostWei) : retrieve_kitMint st amt val = none := by
  unfold retrieve_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem retrieve_kit_zero_owner_rejected (st : ContractState) :
    retrieve_kitAcceptOwner st 0 = none := by
  simp [retrieve_kitAcceptOwner]
end LeanVerify
