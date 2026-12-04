import LeanVerify.Transitions
namespace LeanVerify
def qmoosashieldWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosashieldQuotaCap
end LeanVerify
