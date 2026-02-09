# Delegation policy: when is an agent considered delegated to act?
# In production this would be driven by identity/entitlement data.

package gateway.delegation

# Delegation is valid when the agent has a user_id and non-empty scope.
valid if {
	input.delegation.user_id != ""
	count(input.delegation.scope) > 0
}
