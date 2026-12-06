import LeanVerify.Invariants
namespace LeanVerify
theorem torx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torx_gateMint st amt val = none := by
  simp [torx_gateMint, hLock]

theorem torx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torx_gateUnitCostWei) : torx_gateMint st amt val = none := by
  unfold torx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem torx_gate_zero_owner_rejected (st : ContractState) :
    torx_gateAcceptOwner st 0 = none := by
  simp [torx_gateAcceptOwner]
end LeanVerify
