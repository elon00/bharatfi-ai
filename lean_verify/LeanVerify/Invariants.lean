import LeanVerify.Transitions
namespace LeanVerify
def bharatfi_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bharatfi_aiQuotaCap
end LeanVerify
