import LeanVerify.Correctness
namespace LeanVerify
def delphi_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphi_gateMint delphi_gateInit 2 (2 * delphi_gateUnitCostWei)).isSome = true := by decide
example : delphi_gateMint { delphi_gateInit with locked := 2 } 1 delphi_gateUnitCostWei = none := by decide
example : delphi_gateAcceptOwner delphi_gateInit 0 = none := by decide
end LeanVerify
