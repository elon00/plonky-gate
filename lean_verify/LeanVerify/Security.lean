import LeanVerify.Invariants
namespace LeanVerify
theorem plonky_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plonky_gateMint st amt val = none := by
  simp [plonky_gateMint, hLock]

theorem plonky_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plonky_gateUnitCostWei) : plonky_gateMint st amt val = none := by
  unfold plonky_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem plonky_gate_zero_owner_rejected (st : ContractState) :
    plonky_gateAcceptOwner st 0 = none := by
  simp [plonky_gateAcceptOwner]
end LeanVerify
