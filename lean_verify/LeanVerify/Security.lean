import LeanVerify.Invariants
namespace LeanVerify
theorem spatialx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spatialxMint st amt val = none := by
  simp [spatialxMint, hLock]

theorem spatialx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spatialxUnitCostWei) : spatialxMint st amt val = none := by
  unfold spatialxMint
  simp [Nat.not_le_of_lt hUnder]

theorem spatialx_zero_owner_rejected (st : ContractState) :
    spatialxAcceptOwner st 0 = none := by
  simp [spatialxAcceptOwner]
end LeanVerify
