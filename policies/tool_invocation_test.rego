package gateway

test_allow_when_delegation_valid if {
	allow with input as {
		"agent_id": "agent-1",
		"tool_id": "tool/search",
		"delegation": {
			"user_id": "user-1",
			"scope": ["search", "read"]
		}
	}
}

test_deny_when_no_delegation if {
	deny with input as {
		"agent_id": "agent-1",
		"tool_id": "tool/search"
	}
}

test_deny_when_empty_scope if {
	deny with input as {
		"agent_id": "agent-1",
		"tool_id": "tool/search",
		"delegation": {
			"user_id": "user-1",
			"scope": []
		}
	}
}
