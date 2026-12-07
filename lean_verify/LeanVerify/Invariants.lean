import LeanVerify.Transitions
namespace LeanVerify
def tanzania_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= tanzania_sovereign_aiQuotaCap
end LeanVerify
