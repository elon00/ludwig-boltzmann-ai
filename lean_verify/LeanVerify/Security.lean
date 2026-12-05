import LeanVerify.Invariants
namespace LeanVerify
theorem ludwig_boltzmann_ai_curve_price_nonzero (supply : Nat) :
    ludwig_boltzmann_aiCurvePrice supply > 0 := by
  unfold ludwig_boltzmann_aiCurvePrice ludwig_boltzmann_aiInitialPrice
  omega

theorem ludwig_boltzmann_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ludwig_boltzmann_aiDisburse st caller amt = none := by
  simp [ludwig_boltzmann_aiDisburse, hAuth]

theorem ludwig_boltzmann_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ludwig_boltzmann_aiDisburse st caller amt = none := by
  unfold ludwig_boltzmann_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
