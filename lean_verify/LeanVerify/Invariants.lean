import LeanVerify.Transitions
namespace LeanVerify
def meditrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= meditrust_aiQuotaCap
end LeanVerify
