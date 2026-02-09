# Tool invocation policy: allow or deny an agent tool invocation request.
# Combines delegation validity with tool-specific rules.

package gateway

import data.gateway.delegation

# Allow if delegation is valid and the tool is permitted for the scope.
allow if {
	delegation.valid
	tool_permitted
}

# Tool is permitted when its ID is in the delegated scope (or default allow for demo).
tool_permitted if {
	# Demo: allow any tool when delegation is valid.
	# Later: input.tool_id in input.delegation.scope
	true
}

# Deny is the negation of allow (for explicit audit reason).
deny if {
	not allow
}
