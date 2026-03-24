# Data Model: ReAct Orchestration

**Feature**: 012-react-orchestration | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Reasoning Step | Step Functions State | thought, action, observation |
| Tool | Lambda Function | tool_name, input_schema, output_schema |
| Execution | Step Functions Execution | execution_id, iterations, final_answer |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
