import LeanVerify.Correctness
namespace LeanVerify
def insurex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (insurex_kitMint insurex_kitInit 2 (2 * insurex_kitUnitCostWei)).isSome = true := by decide
example : insurex_kitMint { insurex_kitInit with locked := 2 } 1 insurex_kitUnitCostWei = none := by decide
example : insurex_kitAcceptOwner insurex_kitInit 0 = none := by decide
end LeanVerify
