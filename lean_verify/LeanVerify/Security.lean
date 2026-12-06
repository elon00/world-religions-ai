import LeanVerify.Invariants
namespace LeanVerify
theorem world_religions_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : world_religions_aiMint st amt val = none := by
  simp [world_religions_aiMint, hLock]

theorem world_religions_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * world_religions_aiUnitCostWei) : world_religions_aiMint st amt val = none := by
  unfold world_religions_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem world_religions_ai_zero_owner_rejected (st : ContractState) :
    world_religions_aiAcceptOwner st 0 = none := by
  simp [world_religions_aiAcceptOwner]
end LeanVerify
