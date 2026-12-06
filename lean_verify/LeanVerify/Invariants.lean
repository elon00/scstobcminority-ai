import LeanVerify.Transitions
namespace LeanVerify
def scstobcminority_aiCurvePrice (supply : Nat) : Nat :=
  scstobcminority_aiInitialPrice + scstobcminority_aiSlope * supply
end LeanVerify
