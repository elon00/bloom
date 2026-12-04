import LeanVerify.Invariants
namespace LeanVerify
theorem bloom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bloomMint st amt val = none := by
  simp [bloomMint, hLock]

theorem bloom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bloomUnitCostWei) : bloomMint st amt val = none := by
  unfold bloomMint
  simp [Nat.not_le_of_lt hUnder]

theorem bloom_zero_owner_rejected (st : ContractState) :
    bloomAcceptOwner st 0 = none := by
  simp [bloomAcceptOwner]
end LeanVerify
