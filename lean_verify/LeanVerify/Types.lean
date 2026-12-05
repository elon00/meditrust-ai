-- Grounded in meditrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def meditrust_aiQuotaCap : Nat := 10000
def meditrust_aiEpochUnit : Nat := 100000
inductive MeditrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
