import LeanVerify.Transitions
namespace LeanVerify
def dominican_republic_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= dominican_republic_sovereign_aiQuotaCap
end LeanVerify
