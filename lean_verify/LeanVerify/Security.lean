import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_yield_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_yield_protocolMint st amt val = none := by
  simp [qmoosa_yield_protocolMint, hLock]

theorem qmoosa_yield_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_yield_protocolUnitCostWei) : qmoosa_yield_protocolMint st amt val = none := by
  unfold qmoosa_yield_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_yield_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_yield_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_yield_protocolAcceptOwner]
end LeanVerify
