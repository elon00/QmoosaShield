-- Grounded in QmoosaShield (tests/reality_check_harness.py, server.ts, vite.config.ts, netlify/functions/api.mjs)
namespace LeanVerify
def qmoosashieldQuotaCap : Nat := 10000
def qmoosashieldEpochUnit : Nat := 100000
inductive QmoosashieldStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
