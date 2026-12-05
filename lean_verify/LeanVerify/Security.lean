import LeanVerify.Invariants
namespace LeanVerify
theorem insurex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : insurex_kitMint st amt val = none := by
  simp [insurex_kitMint, hLock]

theorem insurex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * insurex_kitUnitCostWei) : insurex_kitMint st amt val = none := by
  unfold insurex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem insurex_kit_zero_owner_rejected (st : ContractState) :
    insurex_kitAcceptOwner st 0 = none := by
  simp [insurex_kitAcceptOwner]
end LeanVerify
