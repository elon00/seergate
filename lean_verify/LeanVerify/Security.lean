import LeanVerify.Invariants
namespace LeanVerify
theorem seergate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seergateMint st amt val = none := by
  simp [seergateMint, hLock]

theorem seergate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seergateUnitCostWei) : seergateMint st amt val = none := by
  unfold seergateMint
  simp [Nat.not_le_of_lt hUnder]

theorem seergate_zero_owner_rejected (st : ContractState) :
    seergateAcceptOwner st 0 = none := by
  simp [seergateAcceptOwner]
end LeanVerify
