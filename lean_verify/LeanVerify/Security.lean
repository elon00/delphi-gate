import LeanVerify.Invariants
namespace LeanVerify
theorem delphi_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphi_gateMint st amt val = none := by
  simp [delphi_gateMint, hLock]

theorem delphi_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphi_gateUnitCostWei) : delphi_gateMint st amt val = none := by
  unfold delphi_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphi_gate_zero_owner_rejected (st : ContractState) :
    delphi_gateAcceptOwner st 0 = none := by
  simp [delphi_gateAcceptOwner]
end LeanVerify
