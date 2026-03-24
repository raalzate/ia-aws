# Data Model: Multi-Agent Orchestration

**Feature**: 011-multi-agent-orchestration | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Supervisor Agent | Bedrock Agent | agent_id, instruction, model_id |
| Sub-Agent | Bedrock Agent | agent_id, domain, action_groups |
| Action Group | Bedrock AgentActionGroup | api_schema, lambda_arn |
| User Session | Agent Session | session_id, history, context |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
