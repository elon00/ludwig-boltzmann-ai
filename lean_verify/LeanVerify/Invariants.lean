import LeanVerify.Transitions
namespace LeanVerify
def ludwig_boltzmann_aiCurvePrice (supply : Nat) : Nat :=
  ludwig_boltzmann_aiInitialPrice + ludwig_boltzmann_aiSlope * supply
end LeanVerify
