import LeanVerify.Transitions
namespace LeanVerify
def guatemala_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= guatemala_sovereign_aiQuotaCap
end LeanVerify
