import LeanVerify.Invariants
namespace LeanVerify
theorem scstobcminority_ai_curve_price_nonzero (supply : Nat) :
    scstobcminority_aiCurvePrice supply > 0 := by
  unfold scstobcminority_aiCurvePrice scstobcminority_aiInitialPrice
  omega

theorem scstobcminority_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : scstobcminority_aiDisburse st caller amt = none := by
  simp [scstobcminority_aiDisburse, hAuth]

theorem scstobcminority_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : scstobcminority_aiDisburse st caller amt = none := by
  unfold scstobcminority_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
