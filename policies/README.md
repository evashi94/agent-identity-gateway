# OPA Policies (demonstration)

In production, policies would typically be hosted in a separate repository and loaded by the gateway. This folder is for **demonstration only** so the MVP stays self-contained.

## Layout

- **delegation.rego** — defines when an agent is considered delegated to act (e.g., user/scope).
- **tool_invocation.rego** — allow/deny for agent tool invocation requests.

## Input shape (for evaluation)

The gateway will pass JSON input to OPA in this form:

```json
{
  "agent_id": "agent-123",
  "tool_id": "tool/search",
  "delegation": {
    "user_id": "user-456",
    "scope": ["search", "read"]
  }
}
```

## Local testing

Use the OPA CLI to test policies without the gateway:

```bash
opa test ./policies/ -v
opa run --server policies/
# Then POST to http://localhost:8181/v1/data/gateway/allow with input body
```
