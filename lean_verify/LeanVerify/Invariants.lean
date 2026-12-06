import LeanVerify.Transitions
namespace LeanVerify
def mauritania_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mauritania_sovereign_aiQuotaCap
end LeanVerify
