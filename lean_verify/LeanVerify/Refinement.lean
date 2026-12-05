import LeanVerify.Correctness
namespace LeanVerify
def ludwig_boltzmann_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ludwig_boltzmann_aiDisburse ludwig_boltzmann_aiInitReserve 7 200).isSome = true := by decide
example : ludwig_boltzmann_aiDisburse ludwig_boltzmann_aiInitReserve 9 200 = none := by decide
example : ludwig_boltzmann_aiDisburse ludwig_boltzmann_aiInitReserve 7 600 = none := by decide
end LeanVerify
