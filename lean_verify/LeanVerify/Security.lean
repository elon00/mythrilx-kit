import LeanVerify.Invariants
namespace LeanVerify
theorem mythrilx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mythrilx_kitMint st amt val = none := by
  simp [mythrilx_kitMint, hLock]

theorem mythrilx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mythrilx_kitUnitCostWei) : mythrilx_kitMint st amt val = none := by
  unfold mythrilx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem mythrilx_kit_zero_owner_rejected (st : ContractState) :
    mythrilx_kitAcceptOwner st 0 = none := by
  simp [mythrilx_kitAcceptOwner]
end LeanVerify
