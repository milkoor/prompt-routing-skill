---
name: prompt-routing
description: Route coding tasks to minimal, human-structured, or expanded-constrained prompt posture based on task risk, ambiguity, and boundary sensitivity. Use when choosing how to frame a task before execution.
---

# Prompt Routing

Use this skill to choose the prompt posture before starting a coding task.

## Origin

This skill was extracted from the `causetrace` cross-project prompt morphology work.
`causetrace` was used to observe how different prompt postures changed runtime traces in real projects, and this skill turns that research into a practical routing step.

In practice:

- `prompt-routing` chooses the prompt posture
- `causetrace` measures the resulting morphology and helps validate whether the choice was useful

## Labels

Use these labels when recording routed work:

- `prompt-routing`
- `routed-prompt`
- `causetrace-prompt-posture`

## Lane Boundary

This skill produces a workflow intervention lane, not a natural native prompt lane.

- `direct-prompt native trace` is the native baseline
- `routed-prompt trace` must stay separate from direct-native conclusions
- `expanded prompt study trace` belongs in the controlled / intervention lane
- `external trajectory` remains external

## Goal

Select the lightest prompt posture that still protects correctness.

## Posture selection

### Minimal prompt

Use for:

- open-ended feature work
- ordinary implementation tasks
- exploratory debugging where the root cause is still unclear

Keep the prompt short and natural. Do not over-specify the path.

### Human-structured prompt

Use for:

- medium-complexity tasks
- tasks that benefit from a little structure
- tasks where you want guidance without over-constraining exploration

Add the key constraints, expected checks, and desired output shape.

### Expanded-constrained prompt

Use for:

- safety-sensitive work
- boundary-sensitive work
- calibrations, fallback logic, permissions, validation, or risk control
- debug tasks where the failure mode is known and needs containment

State the constraints explicitly and preserve validation steps.

## Decision rule

1. If the task is low-risk and exploratory, prefer `minimal prompt`.
2. If the task is moderately complex, prefer `human-structured prompt`.
3. If the task is risk-sensitive or boundary-sensitive, prefer `expanded-constrained prompt`.
4. If the user already specified a prompt posture, obey it unless it is unsafe.

## Output

Return:

- selected posture
- one-line reason
- whether the task should stay in that posture for the run

## Causetrace Integration

This skill emits explicit, machine-readable intervention metadata so `causetrace` can classify routed-prompt traces into the `routed_prompt_intervention` lane without heuristic inference.

When the routing decision is made, include this structured block in the output:

```yaml
causetrace_tags:
  - prompt-routing
  - routed-prompt
  - causetrace-prompt-posture

intervention_lane: routed_prompt_intervention
intervention_evidence_level: strong
intervention_evidence_source: prompt-routing-skill
prompt_posture: <minimal_prompt | expanded_constrained_prompt | human_structured_prompt>
routing_decision_id: <stable-id>
selected_prompt_style: <style>
routing_reason: <brief reason>
```

Example (expanded-constrained prompt for a safety-sensitive task):

```yaml
causetrace_tags:
  - prompt-routing
  - routed-prompt
  - causetrace-prompt-posture

intervention_lane: routed_prompt_intervention
intervention_evidence_level: strong
intervention_evidence_source: prompt-routing-skill
prompt_posture: expanded_constrained_prompt
routing_decision_id: route_20260613_a1b2c3
selected_prompt_style: expanded_constrained_prompt
routing_reason: boundary_sensitive_calibration
```

This metadata block is the auditable evidence that causetrace uses to place the session in `routed_prompt_intervention` lane. Without it, routed sessions are indistinguishable from native direct-prompt traces.

## Guardrails

- Do not turn every task into an expanded prompt.
- Do not expand when the task still needs exploration.
- Do not remove user intent.
- Keep the routing decision separate from implementation work.
