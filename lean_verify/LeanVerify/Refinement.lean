import LeanVerify.Correctness
namespace LeanVerify
def guatemala_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (guatemala_sovereign_aiExecute guatemala_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : guatemala_sovereign_aiExecute guatemala_sovereign_aiInitNode 101 5 false = none := by decide
example : guatemala_sovereign_aiExecute { guatemala_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
