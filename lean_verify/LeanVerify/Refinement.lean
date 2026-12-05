import LeanVerify.Correctness
namespace LeanVerify
def meditrust_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (meditrust_aiExecute meditrust_aiInitNode 101 5 true).isSome = true := by decide
example : meditrust_aiExecute meditrust_aiInitNode 101 5 false = none := by decide
example : meditrust_aiExecute { meditrust_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
