import LeanVerify.Correctness
namespace LeanVerify
def scstobcminority_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (scstobcminority_aiDisburse scstobcminority_aiInitReserve 7 200).isSome = true := by decide
example : scstobcminority_aiDisburse scstobcminority_aiInitReserve 9 200 = none := by decide
example : scstobcminority_aiDisburse scstobcminority_aiInitReserve 7 600 = none := by decide
end LeanVerify
