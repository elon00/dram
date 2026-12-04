import LeanVerify.Invariants
namespace LeanVerify
theorem dram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dramMint st amt val = none := by
  simp [dramMint, hLock]

theorem dram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dramUnitCostWei) : dramMint st amt val = none := by
  unfold dramMint
  simp [Nat.not_le_of_lt hUnder]

theorem dram_zero_owner_rejected (st : ContractState) :
    dramAcceptOwner st 0 = none := by
  simp [dramAcceptOwner]
end LeanVerify
