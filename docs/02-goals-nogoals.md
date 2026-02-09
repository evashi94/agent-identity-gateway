# Goals & Non-Goals

## Goals

### 1. First-Class Agent Identity
Define a model in which agents are represented as explicit identities, distinct from both human users and backend services.
This includes capturing:
- agent principals
- associated owners or initiators
- delegation context (e.g. which user authorized the agent's actions)

### 2. Delegated Authorization Boundary
Enable agents to act only within scopes explicitly delegated by an initiating user or system. Delegation should be:
- bounded
- auditable
- revocable

### 3. Centralized Policy Enforcement
Introduce a single enforcement point for tool invocation decisions, decoupling authorization logic from application-specific implementations. 
Policy should support:
- least privilege access control
- tool-level constraints
- action-level differentiation

### 4. Secure Tool Invocation Control Plane
Establish a control plan abstraction that governs:
- which tools may be invoked by agents
- under what conditions (e.g. time, context, delegation)
- with what identity context (e.g. which user authorized the action)

### 5. Auditability and Traceability
Ensure all agent-driven actions produce structured records capturing:
- initiating identity
- agent identity
- tool invoked
- authorization decision rationale
This enables investigation, debugging and governance oversight of agent behavior.


## Non-Goals
### Model Training or Fine-tuning
This project does not address the training, fine-tuning, or architecture of language models themselves.
### Conversational UI or Agent Product Surface
The gateway is infrastructure-focused and does not include any chat interface, agent orchestration logic, or user-facing product components.
### Full Production Hardening
While the design considers security boundaries, the repository is not intended as a complete production system with features like high availability, scalability, or operational tooling. 
### Replacing Existing IAM Systems
The gateway is designed to complement, not replace, existing identity and access management systems. It focuses on the execution boundary for agent actions, rather than general user or service identity management.
