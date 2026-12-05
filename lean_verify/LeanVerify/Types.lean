-- Grounded in bharatfi-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def bharatfi_aiQuotaCap : Nat := 10000
def bharatfi_aiEpochUnit : Nat := 100000
inductive BharatfiAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
