import LeanVerify.Correctness
namespace LeanVerify
def qmoosashieldInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosashieldExecute qmoosashieldInitNode 101 5 true).isSome = true := by decide
example : qmoosashieldExecute qmoosashieldInitNode 101 5 false = none := by decide
example : qmoosashieldExecute { qmoosashieldInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
