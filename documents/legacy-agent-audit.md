# 2026-04-23 旧運用監査記録

既存の分割記録を一つの文書に統合。ここで扱うのは履歴であり、現在の実行条件ではない。

## 20260423-010426-tighten-markdown-math-checker-delimiters

### change_review.md

# Change Review

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex

## Chunk Findings

| Chunk | Finding | Severity | Status |
| ----- | ------- | -------- | ------ |
| checker + test + sync spec | no fix-now findings after reviewing the full checker file, the new regression test, and the shared-surface metadata together | none | approved |

## Reuse And Style Findings

- The checker keeps the existing CLI/report shape and extends only delimiter-policy detection.
- The regression test follows the existing CLI subprocess style used in `tests/tools/`.
- The root-visible test path is restored through the sync spec instead of leaving a repo-local copy.

## Cross-Doc Coverage Review

- Reviewed against the cross-cutting shared-surface docs and sync script, not just the checker file. No omitted migration or sync rule was found.

## Design-Base Implementation Review

- `R-C1`: `vendor/agent-canon/tools/docs/check_markdown_math.py`, `vendor/agent-canon/tests/tools/test_check_markdown_math.py`
- `R-C2`: `tools/sync_agent_canon.sh`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`
- No design drift from the stated scope was found.

## Canonical Tree-Head Review

- Canonical shared paths were updated in `vendor/agent-canon/`.
- The root test path is a symlink view, not a second truth surface.
- No backup file, snapshot copy, or parallel checker implementation was introduced.

## Remaining Work Review

- This review covers the full requested implementation scope. Remaining work is mechanical closeout only: commit, push, and artifact finalization.

## User Request Trace Review

- The diff satisfies the checker-policy request and the required shared-canon sync work needed to keep the change canonical.
- No unrelated product drift was introduced.

## Revision Loop

- No revision required.

## Post-Review Fix Rerun Requirement

- No post-review fix was required at this stage.

## Follow-Up

- Proceed to final review and closeout.


### closeout_gate.md

# Closeout Gate

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex

## Gate Status

- verifier_status: pass
- auditor_status: resolved
- required_reviews_complete: yes
- validation_complete: yes
- request_contract_complete: yes
- all_planned_chunks_complete: yes
- overall_delivery_complete: yes
- spec_product_coverage_complete: yes
- review_findings_integrated: yes
- post_fix_full_review_complete: yes
- canonical_tree_head_complete: yes
- commit_created: yes
- push_completed: yes
- user_completion_report: unlocked

## Unlock Rule

`user_completion_report` を `unlocked` にしてよいのは、少なくとも次を満たしたあとだけです。

- verifier_status: pass
- auditor_status: resolved
- required_reviews_complete: yes
- validation_complete: yes
- request_contract_complete: yes
- all_planned_chunks_complete: yes
- overall_delivery_complete: yes
- spec_product_coverage_complete: yes
- review_findings_integrated: yes
- post_fix_full_review_complete: yes
- canonical_tree_head_complete: yes
- commit_created: yes
- push_completed: yes

## Completion Boundary Evidence

- `schedule.md` remained the TODO source of truth and all work units `W1`-`W4` are complete.
- The whole requested scope is complete: checker logic, regression coverage, shared-surface sync metadata, validation, commit, and push.
- This is not a checkpoint because no requested behavior remains outside canonical paths or deferred follow-up.

## Spec-To-Product Coverage Evidence

- `R-C1`: `vendor/agent-canon/tools/docs/check_markdown_math.py` rejects legacy delimiters, standalone `$...$` display lines, single-dollar display block delimiters, and inline `$$...$$`
- `R-C2`: `vendor/agent-canon/tests/tools/test_check_markdown_math.py`, `tests/tools/test_check_markdown_math.py`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`, and `vendor/agent-canon/tools/sync_agent_canon.sh`
- `R-E1`: targeted pytest runs on vendor and root test paths
- `R-E2`: `verification.txt`
- `R-E3`: this closeout gate plus `verification.txt`

## Review Finding Integration Evidence

- `change_review.md`: approved with no fix-now findings after full-file review of the checker, test, and sync-spec changes
- `final_review.md`: approved
- No finding was deferred as follow-up

## Post-Fix Full Review Evidence

- No post-review fix landed after the approved change review and final review.

## Canonical Tree-Head Evidence

- Canonical shared-tool paths:
  - `vendor/agent-canon/tools/docs/check_markdown_math.py`
  - `vendor/agent-canon/tests/tools/test_check_markdown_math.py`
  - `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`
  - `vendor/agent-canon/documents/agent-canon-subtree-migration.md`
  - `vendor/agent-canon/tools/sync_agent_canon.sh`
- Root exposure uses the sync-managed symlink `tests/tools/test_check_markdown_math.py`.
- No backup file, copied implementation, or alternate checker surface remains.

## Evidence

- Product commit: `75ddb79`
- Project closeout head: `6139a9a`
- Shared canon main: `9e056c1`
- Branch: `main`
- Push targets:
  - `origin/main`
  - `/mnt/git/agent-canon.git` `main` via `/mnt/l/workspace/agent-canon`
- Validation:
  - `python3 -m pytest tests/tools/test_check_markdown_math.py -q --tb=short`
  - `python3 -m pytest vendor/agent-canon/tests/tools/test_check_markdown_math.py -q --tb=short`
  - `python3 tools/docs/check_markdown_math.py vendor/agent-canon/tests/tools/test_check_markdown_math.py vendor/agent-canon/tools/docs/check_markdown_math.py`
  - `bash tools/sync_agent_canon.sh check`
  - `make docs-check`
  - `make agent-checks`
  - `make agent-canon-pr-check`
  - `python3 -m pytest /mnt/l/workspace/agent-canon/tests/tools/test_check_markdown_math.py -q --tb=short`
  - `python3 /mnt/l/workspace/agent-canon/tools/docs/check_markdown_math.py /mnt/l/workspace/agent-canon/tests/tools/test_check_markdown_math.py /mnt/l/workspace/agent-canon/tools/docs/check_markdown_math.py`
- Review artifacts:
  - `change_review.md`
  - `final_review.md`


### decision_log.md

# Decision Log

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}
- Created At (UTC): {\{CREATED_AT}}

## Goal

<!-- Record the target outcome and acceptance criteria. -->

## Constraints

- Keep edits inside the approved scope.
- Run verification before closeout.
- Escalate if scope, safety, or ownership becomes unclear.

## Decisions

| Time (UTC) | Agent | Decision | Reason | Evidence |
| ---------- | ----- | -------- | ------ | -------- |

## Handoffs

| From | To  | Gate | Status |
| ---- | --- | ---- | ------ |


### design_brief.md

# Detailed Design Brief

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Goals

<!-- Describe the design goal in implementation-facing terms. The goal is to produce the design document that implementation will follow. -->

## Existing Code And Docs To Reuse

<!-- List the local modules, helpers, tests, docs, and naming patterns that must be reused or mirrored. -->

## Upstream Requirement Packet

<!-- List the exact document paths the designer read before writing this design: user_request_contract.md, schedule.md, intent_brief.md, waterfall workflow docs, and other governing docs. Do not rely on chat-only context. -->

## Installed Libraries And Existing Implementation Survey

<!-- List the dependency surfaces, installed libraries, existing helpers/modules/tests/docs you inspected before deciding the implementation shape. Record whether each candidate is reused, extended, replaced, or rejected, and why existing libraries or existing implementation are insufficient when you add something new. -->

## Implementation Source Packet

<!-- List every artifact the worker must read before editing: user_request_contract.md, schedule.md, this design brief, design_review.md, document_flow_review.md, test_plan.md, repo docs, dependency surfaces, code paths, tests, and external references if any. Mark each item required or not used. -->

## Canonical Tree-Head Plan

<!-- Name the only canonical design-document paths and implementation paths that may remain tracked after this task. List every non-canonical draft, snapshot, backup file, copied implementation, mirrored directory, or parallel design doc that must be deleted or must not be created. State that the durable product state is the current tree head only. -->

## Patterns And Writing Style To Mirror

<!-- Record the existing coding and documentation style that implementation must follow. -->

## Reader Path And Term Introduction

<!-- Record the intended top-down reading order, which terms must be defined before use, and where the reader must reach the key decision points. -->

## Request Clause Mapping

<!-- Record which user-request clause IDs this design satisfies and which clause IDs remain outside this pass. -->

## File-By-File Design

<!-- Describe the planned file edits, boundaries, interfaces, and expected diff shape in detail. -->

## Design-To-Implementation Trace

<!-- For each planned edit, map design section, user-request clause ID, source/reuse document or code path, test-plan item, and expected validation evidence. The worker must cite this mapping before editing. -->

## Identifier And Naming Plan

<!-- List every new or renamed variable, function, class, file, CLI flag, config key, and public API surface. For each item, record the chosen name, local precedent, rejected alternatives if relevant, and whether the name is implementation-blocking. -->

## Validation And Rollback Plan

<!-- Describe how the design will be validated and what rollback or fallback path exists. -->

## Risks

<!-- Capture tradeoffs, known risks, and fallback options. -->


### design_review.md

# Detailed Design Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Findings

| Area | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Document Completeness Review

<!-- Check whether the design document is concrete enough for implementation without hidden assumptions. -->

## Reuse And Style Review

<!-- Check whether existing code, naming, APIs, tests, and docs style are being followed. -->

## Cross-Doc Coverage Review

<!-- Check whether the design looked beyond the parent document chain and covered relevant cross-cutting docs such as review policy, guardrails, notes lifecycle, learning workflow, and migration/integration docs. Return revise if the design stayed inside one document branch and missed adjacent governing docs. -->

## Upstream Requirement Packet Review

<!-- Check whether the design explicitly cites the upstream documented requirement packet: request contract, schedule, intent brief, waterfall docs, and other governing documents. Return revise if the design appears to rely on chat-only memory. -->

## Implementation Source Packet Review

<!-- Check whether the design names every required read-before-edit artifact: request contract, schedule, design, design review, document flow review, test plan, repo docs, code paths, tests, and external references. Return revise if the worker would need chat context or unstated assumptions. -->

## Canonical Tree-Head Review

<!-- Check whether the design fixes the canonical design-document paths and implementation paths that may remain in the tracked tree, and whether it explicitly deletes or forbids non-canonical drafts, snapshots, mirrored directories, backup files, or copied implementations. Return revise if the task would preserve multiple truths beyond the current tree head. -->

## Identifier And Naming Review

<!-- Check whether every new or renamed identifier, path, CLI flag, config key, and public API is fixed by the design or local precedent. Return revise if the worker would need to invent any reusable or user-facing name. -->

## Design-To-Implementation Trace Review

<!-- Check whether each planned edit maps to a design section, user-request clause ID, reuse precedent or source document, test-plan item, and validation evidence. Return revise if any implementation slice cannot cite this trace. -->

## Implementation Readiness Review

<!-- Check whether the design is actually ready for implementation and whether it passes the most important pre-implementation gate. Top-down document readability is handled separately in document_flow_review.md. -->

## Revision Loop

<!-- Record what the designer must revise, whether the issue stays in detailed design, or whether the task must return to planning. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### docs_workflow_review.md

# Docs Workflow Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Canon And Adapter Findings

<!-- Record duplication, stale wrapper text, and cases where settings must replace prose. -->

## Required Canon Updates

| Surface | Finding | Status |
| ------- | ------- | ------ |

## Follow-Up

<!-- Record remaining docs/workflow cleanup items. -->


### document_flow_review.md

# Document Flow Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Findings

| Area | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Top-Down Readthrough

<!-- Check whether a first reader can follow the document from top to bottom without backtracking. -->

## Term And Prerequisite Introduction

<!-- Check whether terms, assumptions, and prerequisites are introduced before they are used. -->

## Section Order And Reader Path

<!-- Check whether section order supports the intended reader path and whether key decisions appear before implementation detail. -->

## Rewrite Targets

<!-- Record concrete rewrite points needed to make the document readable in order. -->

## Revision Loop

<!-- Record what the designer must rewrite so the top-down reader path becomes approval-ready. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### final_review.md

# Final Review

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex

## Ship Blockers

| Finding | Severity | Status |
| ------- | -------- | ------ |
| none | none | clear |

## Design Trace Acceptance

- Final diff remains traceable to `R-C1` and `R-C2`.
- Product paths: `vendor/agent-canon/tools/docs/check_markdown_math.py`, `vendor/agent-canon/tests/tools/test_check_markdown_math.py`
- Sync/document paths: `tools/sync_agent_canon.sh`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`

## Planned Work Completion Review

- Product work is complete and `schedule.md` remains the task TODO source of truth.
- `work_log.md` records kickoff, implementation, sync-surface correction, and validation.
- Closeout remains pending only until commit/push evidence is written.

## Cross-Doc Coverage Review

- The task included both checker logic and the shared-surface/migration docs needed to keep the change canonical.
- No cross-cutting doc omission blocks acceptance.

## Spec-To-Product Coverage Review

- `R-C1`: enforced by `vendor/agent-canon/tools/docs/check_markdown_math.py` and covered by `vendor/agent-canon/tests/tools/test_check_markdown_math.py`
- `R-C2`: enforced by `tools/sync_agent_canon.sh`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, and `vendor/agent-canon/documents/agent-canon-subtree-migration.md`
- `R-E1`: satisfied by targeted pytest runs on vendor and root paths
- `R-E2`: satisfied by `bash tools/sync_agent_canon.sh check`, `make docs-check`, `make agent-checks`, and `make agent-canon-pr-check`
- `R-E3`: pending commit/push recording in closeout artifacts

## Review Finding Incorporation Review

- `change_review.md` found no fix-now findings after full-file review.
- No separate language-specific or specialist review family was required for this trivial single-writer checker update.

## Post-Fix Full Review Rerun Review

- No post-review fix landed after the approved change review. Validation evidence already reflects the latest diff.

## Canonical Tree-Head Acceptance

- The only durable shared-tool implementation is the current tree head in `vendor/agent-canon/`.
- Root runtime exposure uses the sync-managed symlink view `tests/tools/test_check_markdown_math.py`.
- No non-canonical copy or backup path remains.

## Residual Risks

- Remaining risk is limited to the wording ambiguity in the original inline-math request; the implementation follows existing repo policy and test expectations.

## Decision

- approve


### intent_brief.md

# Intent Brief

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}
- Created At (UTC): {\{CREATED_AT}}

## User Intent

<!-- Rewrite the user's request in concrete, implementation-facing language. -->

## Atomic User Request Clauses

<!-- Split the user request into clause IDs that will be tracked in user_request_contract.md. -->

## Must-Not-Do Drift

<!-- Record forbidden drift, explicit exclusions, and work the user did not ask for. -->

## Routing Declaration

<!-- Record workflow=<family>, skills=<...>, review=<...> as they were declared in the first work update. -->

## Acceptance Criteria

<!-- List the conditions that must be true for the task to count as done. -->

## Context Sweep Hits

<!-- Record the documents, notes, references, and prior decisions that were found before planning. -->

## Library Sweep Hits

<!-- Record the code, tests, scripts, and existing APIs that were checked for reuse before new implementation. -->

## Existing Code And Docs To Follow

<!-- Capture the local modules, tests, docs, and writing patterns that implementation must mimic or reuse. -->

## Required Stage Agents

<!-- Record which agent or subagent will handle requirements, research, execution planning, plan review, detailed design, detailed design review, document flow review, and implementation. -->

## Ambiguities

<!-- Capture unresolved questions, assumptions, and escalation points. -->


### management_review.md

# Management Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Scope Review

<!-- Check whether user intent, acceptance criteria, and scope are concrete enough. -->

## User Request Coverage Review

<!-- Check whether user_request_contract.md captures every must-do, must-not-do, and completion-evidence clause without silent drops. -->

## Source Bucket Review

<!-- Check whether each clause is labeled as current_request, durable_user_preference, repo_or_code_precedent, domain_or_external_constraint, or unknown_or_open_question, and whether durable preferences are not silently converted into task requirements. -->

## Accumulated Context Resolution Review

<!-- Check whether open questions were first resolved against memory, notes/themes, notes/guardrails, notes/knowledge, notes/failures, documents, prior logs, local code, tests, and external constraints if needed. Return revise if the agent asked the user or left unknowns without this sweep. -->

## Unknown Handling Review

<!-- Check whether unknown_or_open_question appears only in deferred or escalation entries, not in active must-do, must-not-do, or completion-evidence clauses. Return escalate only when accumulated context cannot resolve a scope-changing unknown. -->

## Routing Review

<!-- Check whether workflow=<family>, skills=<...>, review=<...> are declared and whether the right specialist roles and explicit stage subagents were enabled. -->

## Context And Library Sweep Review

<!-- Check whether the required document sweep, dependency/library sweep, and existing-implementation sweep were actually performed before planning, and whether the artifacts record what was inspected. -->

## Reuse-First Review

<!-- Check whether the intake package identifies existing code, docs, and installed libraries that implementation must follow, and whether it records why reuse or extension is insufficient before any new path is proposed. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### python_review.md

# Python Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Python Findings

| File | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Expected Evidence

<!-- Record pyright, pytest, and ruff status or missing evidence. -->


### retrospective.md

# Retrospective

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## What Worked

<!-- Capture techniques, tools, or sequencing that helped. -->

## What Hurt

<!-- Capture friction, surprises, or process gaps. -->

## Follow-ups

<!-- Capture concrete follow-up tasks or policy changes. -->


### schedule.md

# Schedule

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex

## Stage Plan

| Stage | Owner Agent | Review Agent | Inputs | Exit Criteria | Status |
| ----- | ----------- | ------------ | ------ | ------------- | ------ |
| context-and-reuse | parent codex | parent change-review mindset | user request, checker source, sync docs, existing tool-test patterns | request clauses, reuse decision, and canonical shared paths are fixed | complete |
| implementation | parent codex as single writer | parent document-flow and change-review mindset | checker source, test patterns, sync spec docs | checker logic, regression tests, and shared-surface metadata are patched without duplicate truth surfaces | complete |
| validation-and-closeout | parent codex verifier/auditor mindset | parent final-review mindset | patched files plus validation commands | sync check and required validation pass, closeout artifacts are populated, commit/push complete | complete |

## Clause Coverage

| Clause ID | Covered By Stage | Review Gate | Status |
| --------- | ---------------- | ----------- | ------ |
| R-C1 | context-and-reuse, implementation, validation-and-closeout | targeted regression tests plus docs check | complete |
| R-C2 | context-and-reuse, implementation, validation-and-closeout | shared surface sync check plus shared-canon PR gate | complete |
| R-N1 | implementation, validation-and-closeout | canonical-path and sync-surface review | complete |
| R-N2 | implementation, validation-and-closeout | checker regression suite | complete |
| R-E1 | implementation, validation-and-closeout | pytest evidence | complete |
| R-E2 | validation-and-closeout | `verification.txt` | complete |
| R-E3 | validation-and-closeout | `closeout_gate.md` and git evidence | complete |

## Planned Work Units

<!-- This table is the canonical task TODO surface. Keep concrete work units and statuses here until closeout. -->

| Unit ID | Clause IDs | Owner | Completion Evidence | Next Gate | Status |
| ------- | ---------- | ----- | ------------------- | --------- | ------ |
| W1 | R-C1,R-C2 | codex | clause freeze, checker/file inventory, shared-surface reuse decision in run bundle | implementation | complete |
| W2 | R-C1,R-N2,R-E1 | codex | patched `vendor/agent-canon/tools/docs/check_markdown_math.py` plus regression tests | validation | complete |
| W3 | R-C2,R-N1 | codex | patched sync spec and root symlink view for `tests/tools/test_check_markdown_math.py` | validation | complete |
| W4 | R-E2,R-E3 | codex | validation pass, closeout artifacts, commit, push | closeout | complete |

## Task Completion Boundary

- No user-facing completion before the checker logic, regression test, shared sync surface, validation commands, commit, and push are all complete.

## Explicit Subagents

- none; parent direct handling is justified here because the task is a single shared checker, one regression test, and one sync-spec update with a single write scope

## Reuse And Continuity Constraints

- follow the existing checker message style and CLI structure in `vendor/agent-canon/tools/docs/check_markdown_math.py`
- follow the established shared-surface mapping format in `tools/sync_agent_canon.sh`
- follow existing `tests/tools/` CLI-subprocess test style and keep `vendor/agent-canon/` as the source of truth

## Risks

- root-only tests would create repo-local drift for a shared tool; the sync spec must move in the same pass
- changing delimiter policy without tests risks silent regression in docs check behavior
- the inline-math wording in the user request is slightly ambiguous, so the implementation relies on existing repo policy rather than inventing a new convention


### schedule_review.md

# Schedule Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Stage Order Review

<!-- Check stage ordering, dependency realism, and rollback points. -->

## Reviewer Separation Review

<!-- Check that plan review, detailed design review, and document flow review are assigned to different agents. -->

## Subagent Adequacy Review

<!-- Check that the chosen subagents are appropriate for requirements, research, planning, design, and implementation. -->

## Completion Boundary Review

<!-- Check that the schedule separates task-level completion from chunks, slices, checkpoints, and subpasses. Return revise if user-facing completion can unlock before all active clauses and planned work units are resolved. -->

## Risks

<!-- Note schedule risks or sequencing issues. -->

## Revision Loop

<!-- Record which stage the planner must revisit, what must change, and what blocks approval. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### team_manifest.yaml

run:
  id: 20260423-010426-tighten-markdown-math-checker-delimiters
  task: 'tighten markdown math checker delimiters'
  owner: 'codex'
  created_at_utc: 2026-04-23T01:04:26Z
  report_dir: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters'
  workspace_root: '/mnt/l/workspace/project_template'
  team_config: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/agents_config.json'
  team_runtime: '/mnt/l/workspace/project_template/vendor/agent-canon/tools/agent_tools/agent_team.py'
  task_catalog: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/task_catalog.yaml'
  communication_protocol: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/COMMUNICATION_PROTOCOL.md'
  cross_cutting_document_packet:
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
      rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
      rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
    - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
      rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
      rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
      rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
    - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
      rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
      rationale: 'cross_cutting_doc:notes/guardrails/README.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
      rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
    - path: '/mnt/l/workspace/project_template/docker/README.md'
      rationale: 'cross_cutting_doc:docker/README.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
      rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
      rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
roles:
  - id: manager
    activation: always
    status: pending
    codex_agents:
      - requirements_organizer
    owns:
      - user_intent_capture
      - acceptance_criteria
      - user_request_traceability
      - requirement_source_bucket_tracking
      - ambiguity_tracking
      - context_sweep
      - library_sweep
      - planning
      - routing_declaration
      - scope_locking
      - specialist_activation
      - permission_decisions
      - delegation
      - escalation
      - cross_role_handoffs
    required_outputs:
      - intent_brief.md
      - user_request_contract.md
      - schedule.md
      - work_log.md
      - team_manifest.yaml
      - decision_log.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The manager records intake, source-bucketed user request clauses, context sweep, library sweep, routing declarations, the canonical task TODO schedule, the run-local work log, and decisions only in the run artifact bundle.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/decision_log.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/intent_brief.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/team_manifest.yaml'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/work_log.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Requirements and planning start from explicit documented clauses and stage plan.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/intent_brief.md'
          rationale: 'run artifact:intent_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: manager_reviewer
    activation: always
    status: pending
    codex_agents:
      - manager_reviewer
    owns:
      - scope_review
      - acceptance_review
      - source_bucket_review
      - accumulated_context_resolution_review
      - unknown_handling_review
      - routing_review
    required_outputs:
      - management_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The manager reviewer approves or challenges scope, acceptance criteria, source-bucket separation, and specialist activation.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/management_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: designer
    activation: always
    status: pending
    codex_agents:
      - detailed_designer
    owns:
      - solution_design
      - module_boundary_design
      - change_plan
      - detailed_design_documentation
      - existing_code_reuse_plan
      - style_continuity_plan
      - identifier_naming_plan
    required_outputs:
      - design_brief.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The designer produces the detailed design document before coding begins, including reuse-first choices, identifier naming plan, and the existing writing/style conventions to follow.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Detailed design must read upstream documented requirements and waterfall rules before design begins.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/intent_brief.md'
          rationale: 'run artifact:intent_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/canonical/CODEX_WORKFLOW.md'
          rationale: 'workspace doc:agents/canonical/CODEX_WORKFLOW.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: design_reviewer
    activation: always
    status: pending
    codex_agents:
      - detailed_design_reviewer
    owns:
      - design_review
      - risk_review
      - simplicity_review
      - implementation_readiness_review
      - reuse_conformity_review
      - identifier_naming_review
    required_outputs:
      - design_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The design reviewer independently checks the detailed design document, implementation readiness, identifier naming plan, and whether existing code, naming, and writing style are being followed. This is the most important pre-implementation review gate.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Design review checks the same upstream packet and the resulting design brief.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: document_flow_reviewer
    activation: always
    status: pending
    codex_agents:
      - document_flow_reviewer
    owns:
      - top_down_readability_review
      - section_order_review
      - term_introduction_review
      - reader_path_review
      - document_coherence_review
    required_outputs:
      - document_flow_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The document-flow reviewer reads the document linearly from the top and checks whether a first reader can follow the meaning without backtracking. It stays separate from the design reviewer.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/document_flow_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: test_designer
    activation: static_test_design_needed
    status: pending
    codex_agents:
      - test_designer
    owns:
      - static_path_survey
      - boundary_case_design
      - adversarial_case_design
      - failure_mode_inventory
      - regression_test_plan
    required_outputs:
      - test_plan.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The test designer statically analyzes the approved design and existing code paths, then records the nastiest edge cases, failure modes, and regression-focused test plan before implementation expands.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/test_plan.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Test design derives cases from the approved design packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: implementer
    activation: always
    status: pending
    codex_agents:
      - spark_worker
      - worker
    owns:
      - code_and_docs_edits
      - local_validation
      - reuse_first_implementation
      - approved_naming_followthrough
    required_outputs:
      - decision_log.md
      - work_log.md
    write_policy:
      mode: worktree_scope_plus_artifacts
      requires_worktree_scope: true
      notes: 'The implementer is the only role allowed to modify repository files, and only inside WORKTREE_SCOPE.md editable directories. It must extend existing code, mirror existing style, follow approved naming before introducing any new pattern, and keep the run-local work log current as implementation progresses.'
      unresolved_reason: 'WORKTREE_SCOPE.md is required but was not found in the workspace root.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/decision_log.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/work_log.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: true
      notes: 'Implementation must read and cite the approved design packet before editing.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/document_flow_review.md'
          rationale: 'run artifact:document_flow_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/canonical/CODEX_WORKFLOW.md'
          rationale: 'workspace doc:agents/canonical/CODEX_WORKFLOW.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: change_reviewer
    activation: always
    status: pending
    codex_agents:
      - reviewer
      - python_reviewer
      - cpp_reviewer
    owns:
      - implementation_review
      - regression_review
      - design_guardrails
    required_outputs:
      - change_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The implementation reviewer checks each coding chunk, verifies request-clause coverage for that chunk, records fix-now findings, and may only update review artifacts.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/change_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Checkpoint review verifies that implementation cited the approved packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/change_review.md'
          rationale: 'run artifact:change_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: final_reviewer
    activation: always
    status: pending
    codex_agents:
      - reviewer
      - project_reviewer
    owns:
      - final_independent_review
      - ship_blockers
      - risk_summary
    required_outputs:
      - final_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The final reviewer performs an independent ship decision, must reject partial spec-to-product coverage or unapplied fix-now review findings, and remains artifact-only.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/final_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Final review verifies whole-request traceability back to the approved packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/final_review.md'
          rationale: 'run artifact:final_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: verifier
    activation: always
    status: pending
    owns:
      - ci_execution
      - quality_gates
    required_outputs:
      - verification.txt
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Verification may update only the verification artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/verification.txt'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: auditor
    activation: always
    status: pending
    owns:
      - evidence_capture
      - closeout
      - retrospective
    required_outputs:
      - closeout_gate.md
      - retrospective.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Audit closeout is recorded in the closeout gate and retrospective artifacts. The auditor may unlock completion only after spec_product_coverage_complete=yes and review_findings_integrated=yes are evidenced.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/closeout_gate.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/retrospective.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: scheduler
    activation: explicit_execution_plan_required
    status: pending
    codex_agents:
      - execution_planner
    owns:
      - execution_plan
      - dependency_tracking
      - delivery_checkpoints
      - subagent_stage_plan
      - validation_sequence_plan
    required_outputs:
      - schedule.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Execution planning stays in the report bundle and must assign explicit stage owners, review separation, and subagent activation before detailed design begins.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Scheduling reads explicit requirement and plan surfaces.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: schedule_reviewer
    activation: explicit_execution_plan_required
    status: pending
    codex_agents:
      - plan_reviewer
    owns:
      - execution_plan_review
      - dependency_review
      - delivery_risk_review
      - reviewer_separation_review
    required_outputs:
      - schedule_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The schedule reviewer checks execution order, reviewer separation, milestone realism, explicit stage activation, and sequencing risk. It must remain distinct from the design reviewer.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/schedule_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: docs_workflow_steward
    activation: workflow_or_adapter_docs_change_needed
    status: pending
    codex_agents:
      - docs_workflow_steward
    owns:
      - workflow_canon_review
      - adapter_surface_review
      - docs_duplication_review
      - runtime_entrypoint_cleanup_plan
    required_outputs:
      - docs_workflow_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The docs-workflow steward records canon and adapter findings only in the docs-workflow review artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/docs_workflow_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: python_reviewer
    activation: python_change_review_needed
    status: pending
    codex_agents:
      - python_reviewer
    owns:
      - pyright_review
      - pytest_review
      - ruff_review
      - python_behavior_review
    required_outputs:
      - python_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The Python reviewer records type, test, and lint findings only in the python review artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-010426-tighten-markdown-math-checker-delimiters/python_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
context_policies:
  - roles:
      - manager
      - manager_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - decision_log.md
      - team_manifest.yaml
      - management_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - researcher
      - research_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - experimenter
      - experiment_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - scheduler
      - schedule_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - schedule.md
      - schedule_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - infra_steward
      - infra_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - project_reviewer
    mode: assessment_view
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - change_review.md
      - final_review.md
    do_not_share:
      - hidden_chain_of_thought
      - private_debugging_notes
  - roles:
      - docs_workflow_steward
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - schedule.md
      - schedule_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - reproducibility_reviewer
      - scientific_computing_reviewer
      - benchmark_reviewer
      - artifact_reviewer
      - fair_data_reviewer
      - ml_science_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - experiment_log.md
      - experiment_review.md
      - change_review.md
      - final_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - designer
      - design_reviewer
      - document_flow_reviewer
      - test_designer
      - notation_definition_reviewer
      - logic_gap_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - test_plan.md
      - notation_definition_review.md
      - logic_gap_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - experimenter
      - report_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - experiment_log.md
      - experiment_review.md
      - report_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - change_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - python_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - python_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - final_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - final_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - critical_guardian
    mode: assessment_view
    share_only:
      - intent_brief.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - change_review.md
      - final_review.md
      - experiment_log.md
      - experiment_review.md
      - research_notes.md
      - research_review.md
    do_not_share:
      - hidden_chain_of_thought
      - private_debugging_notes
quality_gates:
  - make agent-checks
  - tools/ci/pre_review.sh
  - make ci
artifacts:
  - intent_brief.md
  - user_request_contract.md
  - schedule.md
  - work_log.md
  - team_manifest.yaml
  - decision_log.md
  - management_review.md
  - design_brief.md
  - design_review.md
  - document_flow_review.md
  - test_plan.md
  - change_review.md
  - final_review.md
  - verification.txt
  - closeout_gate.md
  - retrospective.md
  - schedule_review.md
  - docs_workflow_review.md
  - python_review.md


### test_plan.md

# Test Plan

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Static Path Survey

<!-- Record the code paths, branches, error handling, parsing logic, and state transitions that deserve adversarial tests. -->

## Nasty Cases

| Target | Case | Why It Is Nasty | Expected Outcome | Status |
| ------ | ---- | --------------- | ---------------- | ------ |

## Regression Cases To Keep

<!-- Record previously broken or easy-to-rebreak scenarios that must become durable tests. -->

## Implementation Notes

<!-- Record where the worker must add or extend tests while mirroring existing test style. -->


### user_request_contract.md

# User Request Contract

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex
- Created At (UTC): 2026-04-23T01:04:26Z

## Gate Status

- all_clauses_resolved: yes
- forbidden_drift_detected: no
- deferred_clause_ids:
- unresolved_clause_ids:

## Requirements Resolution Sweep

- Searched `memory/USER_PREFERENCES.md`, `documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`, `tools/sync_agent_canon.sh`, `vendor/agent-canon/tools/sync_agent_canon.sh`, `tools/ci/run_docs_checks.sh`, `vendor/agent-canon/tools/docs/check_markdown_math.py`, and existing `tests/tools/` / `vendor/agent-canon/tests/tools/` patterns.
- Resolved from accumulated context:
  - the markdown math checker is a shared-canon tool, so the durable source of truth is `vendor/agent-canon/`
  - root test coverage for shared surfaces should be restored through the sync spec, not by leaving an unsynced root-only file
  - the existing checker and repo precedent already encode inline math as `$...$` and display math as `$$...$$`; the user wording was applied against that existing policy surface

## Resolved From Accumulated Context

| Clause ID | Resolved From | Evidence Path | Resolution | Remaining Risk |
| --------- | ------------- | ------------- | ---------- | -------------- |
| R-C1 | repo_or_code_precedent | `vendor/agent-canon/tools/docs/check_markdown_math.py`, `tools/ci/run_docs_checks.sh` | interpret the request as enforcing display `$$...$$` and inline `$...$` consistently across the markdown math checker | user wording was slightly ambiguous, but repo precedent was already aligned |
| R-C2 | repo_or_code_precedent | `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`, `tools/sync_agent_canon.sh` | shared-canon tool changes must update the shared sync surface and root runtime view in the same pass | none |

## Must-Do Clauses

| Clause ID | Source Bucket | User Wording Or Evidence | Operational Interpretation | Owner Stage | Evidence Path | Status |
| --------- | ------------- | ------------------------- | -------------------------- | ----------- | ------------- | ------ |
| R-C1 | current_request | `MDの書式チェッカを修正して．独立数式は$$ $$，文中は$$に固定` | tighten the markdown math checker so display math is accepted only as `$$...$$` and inline math only as `$...$`, rejecting legacy and mixed delimiter usage | implementation, validation | `vendor/agent-canon/tools/docs/check_markdown_math.py`, `vendor/agent-canon/tests/tools/test_check_markdown_math.py` | resolved |
| R-C2 | repo_or_code_precedent | shared canon changes must use `vendor/agent-canon/` as source of truth | add durable regression coverage and sync metadata in the shared canon, then restore the root runtime view through the canon sync mechanism | implementation, validation, closeout | `vendor/agent-canon/tests/tools/test_check_markdown_math.py`, `vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md`, `vendor/agent-canon/documents/agent-canon-subtree-migration.md`, `tools/sync_agent_canon.sh` | resolved |

## Must-Not-Do Clauses

| Clause ID | Source Bucket | Forbidden Drift | Why It Is Forbidden | Guard Stage | Evidence Path | Status |
| --------- | ------------- | --------------- | ------------------- | ----------- | ------------- | ------ |
| R-N1 | durable_user_preference | leave a root-only test file or repo-local-only checker behavior without shared-canon sync | the user consistently rejects duplicate or parallel truth surfaces; shared tooling must stay canonical in `vendor/agent-canon/` | implementation, validation | sync spec, `bash tools/sync_agent_canon.sh check` | resolved_clean |
| R-N2 | repo_or_code_precedent | accept legacy `\\(...\\)` / `\\[...\\]`, standalone `$...$` display lines, or inline `$$...$$` after the fix | the request is specifically about tightening delimiter policy, so mixed legacy behavior would leave the checker under-specified | implementation, test, validation | checker logic and regression tests | resolved_clean |

## Completion Evidence Clauses

| Clause ID | Source Bucket | Required Evidence | Where It Must Appear | Owner Stage | Status |
| --------- | ------------- | ----------------- | -------------------- | ----------- | ------ |
| R-E1 | current_request | regression tests covering accepted and rejected math delimiter cases | `vendor/agent-canon/tests/tools/test_check_markdown_math.py` and root symlink view `tests/tools/test_check_markdown_math.py` | implementation, validation | resolved |
| R-E2 | repo_or_code_precedent | docs/tooling validation for the updated checker and shared surface sync | `verification.txt` | validation | resolved |
| R-E3 | repo_or_code_precedent | closeout gate proving canonical tree completeness, commit, and push | `closeout_gate.md`, `verification.txt` | closeout | resolved |

## Source Bucket Rules

- Allowed buckets: `current_request`, `durable_user_preference`, `repo_or_code_precedent`, `domain_or_external_constraint`, `unknown_or_open_question`.
- Durable user preferences do not become task requirements unless the current request or repo evidence supports the conversion.
- Unknowns stay unresolved, deferred, or escalated; they are not converted into silent assumptions.
- Active must-do, must-not-do, and completion-evidence clauses must not use `unknown_or_open_question`; unresolved items must move to Deferred Or Rejected Clauses after the resolution sweep.
- Do not stop at the first ambiguity if accumulated notes, repo docs, local code, tests, or prior logs can resolve it without changing user intent.

## Deferred Or Rejected Clauses

| Clause ID | Reason | Escalation Or Follow-Up Path | Status |
| --------- | ------ | ---------------------------- | ------ |
| U-C1 | user wording for inline math omitted spaces and could be read ambiguously | resolved by existing checker policy and repo precedent; no divergent repo-wide convention was found | resolved |

## Update Rule

- Every planning, design, implementation, and review artifact must cite the clause IDs it covers.
- If active work does not map to at least one must-do clause, stop and escalate instead of continuing.
- Closeout stays locked until every must-do and completion-evidence clause is resolved and every must-not-do clause remains clean.


### verification.txt

run_id=20260423-010426-tighten-markdown-math-checker-delimiters
task=tighten markdown math checker delimiters
owner=codex
created_at_utc=2026-04-23T01:04:26Z
status=pass
user_completion_report=unlocked
closeout_gate_status=resolved
validation.targeted_root_pytest=pass
validation.targeted_vendor_pytest=pass
validation.check_markdown_math_cli=pass
validation.sync_agent_canon_check=pass
validation.make_docs_check=pass
validation.make_agent_checks=pass
validation.make_agent_canon_pr_check=pass
validation.agent_canon_targeted_pytest=pass
validation.agent_canon_check_markdown_math_cli=pass
project_template_product_commit=75ddb79
project_template_head_commit=6139a9a
project_template_push=origin/main
agent_canon_main_commit=9e056c1
agent_canon_push=origin/main


### work_log.md

# Work Log

- Run ID: 20260423-010426-tighten-markdown-math-checker-delimiters
- Task: tighten markdown math checker delimiters
- Owner: codex
- Created At (UTC): 2026-04-23T01:04:26Z

## Purpose

- Keep a chronological run-local log for the checker update, sync-surface update, validation, and closeout.

## Entries

- `2026-04-23 10:04 JST | kickoff | request_clause_ids: R-C1,R-C2 | refs: AGENTS.md, user request, make agent-canon-ensure-latest | next: inspect the markdown checker, docs-check entrypoint, and shared-surface rules`
- `2026-04-23 10:06 JST | context-sweep | request_clause_ids: R-C1,R-C2 | refs: vendor/agent-canon/tools/docs/check_markdown_math.py, tools/ci/run_docs_checks.sh, vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md, vendor/agent-canon/documents/agent-canon-subtree-migration.md | next: patch checker behavior and add regression coverage`
- `2026-04-23 10:08 JST | implementation | request_clause_ids: R-C1,R-N2 | refs: vendor/agent-canon/tools/docs/check_markdown_math.py | next: add tests for accepted and rejected delimiter forms`
- `2026-04-23 10:11 JST | sync-surface-fix | request_clause_ids: R-C2,R-N1 | refs: vendor/agent-canon/tests/tools/test_check_markdown_math.py, tools/sync_agent_canon.sh, vendor/agent-canon/documents/SHARED_RUNTIME_SURFACES.md, vendor/agent-canon/documents/agent-canon-subtree-migration.md | next: relink root runtime surface and rerun tests`
- `2026-04-23 10:13 JST | validation | request_clause_ids: R-C1,R-C2,R-E1,R-E2 | refs: python3 -m pytest tests/tools/test_check_markdown_math.py -q --tb=short, python3 -m pytest vendor/agent-canon/tests/tools/test_check_markdown_math.py -q --tb=short, bash tools/sync_agent_canon.sh check, make docs-check, make agent-checks, make agent-canon-pr-check | next: populate review and closeout artifacts, then commit/push`
- `2026-04-23 10:24 JST | commit-product | request_clause_ids: R-C1,R-C2,R-E3 | refs: project_template commit 75ddb79 | next: finalize verification and closeout artifacts, then push project and shared canon`
- `2026-04-23 10:27 JST | push-project | request_clause_ids: R-E3 | refs: project_template head 6139a9a pushed to origin/main | next: propagate the shared-canon delta to agent-canon main`
- `2026-04-23 10:31 JST | push-canon-resolved | request_clause_ids: R-C2,R-E3 | refs: subtree push rejected on synthetic history, agent-canon working clone commit 9e056c1 pushed to origin/main | next: update verification and closeout artifacts with final push evidence`


## 20260423-140741-document-readme-preflight-requirements-f

### change_review.md

# Change Review

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex

## Chunk Findings

| Chunk | Finding | Severity | Status |
| ----- | ------- | -------- | ------ |
| README head warning | no fix-now finding; the new note is at the file head, follows existing style, and covers both subagents and skills | none | approved |

## Reuse And Style Findings

- The edit preserves the existing `IMPORTANT` admonition style and keeps the wording operational.

## Cross-Doc Coverage Review

- Relevant runtime preference notes and README-head style were considered. No omitted cross-cutting doc blocks this change.

## Design-Base Implementation Review

- `R-C1`, `R-C2`, `R-N1`, and `R-E1` are satisfied by `README.md`.
- `R-E2` is satisfied by docs validation recorded in `verification.txt`.

## Canonical Tree-Head Review

- The product diff for this task is the canonical repo-local path `README.md` only.

## Remaining Work Review

- This is the full requested doc update, not a partial slice.

## User Request Trace Review

- The diff satisfies the requested README-head warning and does not introduce unrelated product behavior.

## Revision Loop

- No revision required.

## Post-Review Fix Rerun Requirement

- No post-review fix was required.

## Follow-Up

- Proceed to final review and closeout.


### closeout_gate.md

# Closeout Gate

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex

## Gate Status

- verifier_status: pass
- auditor_status: resolved
- required_reviews_complete: yes
- validation_complete: yes
- request_contract_complete: yes
- all_planned_chunks_complete: yes
- overall_delivery_complete: yes
- spec_product_coverage_complete: yes
- review_findings_integrated: yes
- post_fix_full_review_complete: yes
- canonical_tree_head_complete: yes
- commit_created: yes
- push_completed: yes
- user_completion_report: unlocked

## Unlock Rule

`user_completion_report` を `unlocked` にしてよいのは、少なくとも次を満たしたあとだけです。

- verifier_status: pass
- auditor_status: resolved
- required_reviews_complete: yes
- validation_complete: yes
- request_contract_complete: yes
- all_planned_chunks_complete: yes
- overall_delivery_complete: yes
- spec_product_coverage_complete: yes
- review_findings_integrated: yes
- post_fix_full_review_complete: yes
- canonical_tree_head_complete: yes
- commit_created: yes
- push_completed: yes

## Completion Boundary Evidence

- `schedule.md` remained the task TODO source of truth and all work units `W1`-`W3` are complete.
- The user-requested README-head warning now covers both subagents and skills, validation passed, and commit/push evidence is recorded.

## Spec-To-Product Coverage Evidence

- `R-C1`, `R-C2`, `R-N1`, `R-E1`: `README.md`
- `R-E2`: `verification.txt`

## Review Finding Integration Evidence

- `change_review.md`: approved
- `final_review.md`: approved
- No finding was deferred

## Post-Fix Full Review Evidence

- No post-review fix landed after the approved review artifacts.

## Canonical Tree-Head Evidence

- Canonical product path for this task: `README.md`
- No non-canonical copy or backup path was introduced.

## Evidence

- Branch: `main`
- Commit: `2d8e8a2`
- Push target: `origin/main`
- Validation:
  - `python3 -m pytest tests/tools/test_check_bootstrap_docs.py -q --tb=short`
  - `make docs-check`
- Review artifacts:
  - `change_review.md`
  - `final_review.md`


### decision_log.md

# Decision Log

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}
- Created At (UTC): {\{CREATED_AT}}

## Goal

<!-- Record the target outcome and acceptance criteria. -->

## Constraints

- Keep edits inside the approved scope.
- Run verification before closeout.
- Escalate if scope, safety, or ownership becomes unclear.

## Decisions

| Time (UTC) | Agent | Decision | Reason | Evidence |
| ---------- | ----- | -------- | ------ | -------- |

## Handoffs

| From | To  | Gate | Status |
| ---- | --- | ---- | ------ |


### design_brief.md

# Detailed Design Brief

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Goals

<!-- Describe the design goal in implementation-facing terms. The goal is to produce the design document that implementation will follow. -->

## Existing Code And Docs To Reuse

<!-- List the local modules, helpers, tests, docs, and naming patterns that must be reused or mirrored. -->

## Upstream Requirement Packet

<!-- List the exact document paths the designer read before writing this design: user_request_contract.md, schedule.md, intent_brief.md, waterfall workflow docs, and other governing docs. Do not rely on chat-only context. -->

## Installed Libraries And Existing Implementation Survey

<!-- List the dependency surfaces, installed libraries, existing helpers/modules/tests/docs you inspected before deciding the implementation shape. Record whether each candidate is reused, extended, replaced, or rejected, and why existing libraries or existing implementation are insufficient when you add something new. -->

## Implementation Source Packet

<!-- List every artifact the worker must read before editing: user_request_contract.md, schedule.md, this design brief, design_review.md, document_flow_review.md, test_plan.md, repo docs, dependency surfaces, code paths, tests, and external references if any. Mark each item required or not used. -->

## Canonical Tree-Head Plan

<!-- Name the only canonical design-document paths and implementation paths that may remain tracked after this task. List every non-canonical draft, snapshot, backup file, copied implementation, mirrored directory, or parallel design doc that must be deleted or must not be created. State that the durable product state is the current tree head only. -->

## Patterns And Writing Style To Mirror

<!-- Record the existing coding and documentation style that implementation must follow. -->

## Reader Path And Term Introduction

<!-- Record the intended top-down reading order, which terms must be defined before use, and where the reader must reach the key decision points. -->

## Request Clause Mapping

<!-- Record which user-request clause IDs this design satisfies and which clause IDs remain outside this pass. -->

## File-By-File Design

<!-- Describe the planned file edits, boundaries, interfaces, and expected diff shape in detail. -->

## Design-To-Implementation Trace

<!-- For each planned edit, map design section, user-request clause ID, source/reuse document or code path, test-plan item, and expected validation evidence. The worker must cite this mapping before editing. -->

## Identifier And Naming Plan

<!-- List every new or renamed variable, function, class, file, CLI flag, config key, and public API surface. For each item, record the chosen name, local precedent, rejected alternatives if relevant, and whether the name is implementation-blocking. -->

## Validation And Rollback Plan

<!-- Describe how the design will be validated and what rollback or fallback path exists. -->

## Risks

<!-- Capture tradeoffs, known risks, and fallback options. -->


### design_review.md

# Detailed Design Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Findings

| Area | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Document Completeness Review

<!-- Check whether the design document is concrete enough for implementation without hidden assumptions. -->

## Reuse And Style Review

<!-- Check whether existing code, naming, APIs, tests, and docs style are being followed. -->

## Cross-Doc Coverage Review

<!-- Check whether the design looked beyond the parent document chain and covered relevant cross-cutting docs such as review policy, guardrails, notes lifecycle, learning workflow, and migration/integration docs. Return revise if the design stayed inside one document branch and missed adjacent governing docs. -->

## Upstream Requirement Packet Review

<!-- Check whether the design explicitly cites the upstream documented requirement packet: request contract, schedule, intent brief, waterfall docs, and other governing documents. Return revise if the design appears to rely on chat-only memory. -->

## Implementation Source Packet Review

<!-- Check whether the design names every required read-before-edit artifact: request contract, schedule, design, design review, document flow review, test plan, repo docs, code paths, tests, and external references. Return revise if the worker would need chat context or unstated assumptions. -->

## Canonical Tree-Head Review

<!-- Check whether the design fixes the canonical design-document paths and implementation paths that may remain in the tracked tree, and whether it explicitly deletes or forbids non-canonical drafts, snapshots, mirrored directories, backup files, or copied implementations. Return revise if the task would preserve multiple truths beyond the current tree head. -->

## Identifier And Naming Review

<!-- Check whether every new or renamed identifier, path, CLI flag, config key, and public API is fixed by the design or local precedent. Return revise if the worker would need to invent any reusable or user-facing name. -->

## Design-To-Implementation Trace Review

<!-- Check whether each planned edit maps to a design section, user-request clause ID, reuse precedent or source document, test-plan item, and validation evidence. Return revise if any implementation slice cannot cite this trace. -->

## Implementation Readiness Review

<!-- Check whether the design is actually ready for implementation and whether it passes the most important pre-implementation gate. Top-down document readability is handled separately in document_flow_review.md. -->

## Revision Loop

<!-- Record what the designer must revise, whether the issue stays in detailed design, or whether the task must return to planning. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### docs_workflow_review.md

# Docs Workflow Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Canon And Adapter Findings

<!-- Record duplication, stale wrapper text, and cases where settings must replace prose. -->

## Required Canon Updates

| Surface | Finding | Status |
| ------- | ------- | ------ |

## Follow-Up

<!-- Record remaining docs/workflow cleanup items. -->


### document_flow_review.md

# Document Flow Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Findings

| Area | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Top-Down Readthrough

<!-- Check whether a first reader can follow the document from top to bottom without backtracking. -->

## Term And Prerequisite Introduction

<!-- Check whether terms, assumptions, and prerequisites are introduced before they are used. -->

## Section Order And Reader Path

<!-- Check whether section order supports the intended reader path and whether key decisions appear before implementation detail. -->

## Rewrite Targets

<!-- Record concrete rewrite points needed to make the document readable in order. -->

## Revision Loop

<!-- Record what the designer must rewrite so the top-down reader path becomes approval-ready. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### final_review.md

# Final Review

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex

## Ship Blockers

| Finding | Severity | Status |
| ------- | -------- | ------ |
| none | none | clear |

## Design Trace Acceptance

- Final diff is traceable to `R-C1`, `R-C2`, `R-N1`, and `R-E1` through `README.md`.

## Planned Work Completion Review

- All planned work units are complete and `work_log.md` records kickoff, implementation, validation, and carryover resolution.

## Cross-Doc Coverage Review

- Relevant preference and runtime docs were considered before acceptance. No blocking omission remains.

## Spec-To-Product Coverage Review

- `R-C1`, `R-C2`, `R-N1`, and `R-E1`: `README.md`
- `R-E2`: `verification.txt`

## Review Finding Incorporation Review

- `change_review.md` approved the README diff with no fix-now findings.

## Post-Fix Full Review Rerun Review

- No post-review fix landed after the approved review artifact.

## Canonical Tree-Head Acceptance

- The only product diff for this task is the canonical repo-local path `README.md`.

## Residual Risks

- Remaining risk is limited to the README note being concise rather than a full workflow spec, which matches the user's request for head placement.

## Decision

- approve


### intent_brief.md

# Intent Brief

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}
- Created At (UTC): {\{CREATED_AT}}

## User Intent

<!-- Rewrite the user's request in concrete, implementation-facing language. -->

## Atomic User Request Clauses

<!-- Split the user request into clause IDs that will be tracked in user_request_contract.md. -->

## Must-Not-Do Drift

<!-- Record forbidden drift, explicit exclusions, and work the user did not ask for. -->

## Routing Declaration

<!-- Record workflow=<family>, skills=<...>, review=<...> as they were declared in the first work update. -->

## Acceptance Criteria

<!-- List the conditions that must be true for the task to count as done. -->

## Context Sweep Hits

<!-- Record the documents, notes, references, and prior decisions that were found before planning. -->

## Library Sweep Hits

<!-- Record the code, tests, scripts, and existing APIs that were checked for reuse before new implementation. -->

## Existing Code And Docs To Follow

<!-- Capture the local modules, tests, docs, and writing patterns that implementation must mimic or reuse. -->

## Required Stage Agents

<!-- Record which agent or subagent will handle requirements, research, execution planning, plan review, detailed design, detailed design review, document flow review, and implementation. -->

## Ambiguities

<!-- Capture unresolved questions, assumptions, and escalation points. -->


### management_review.md

# Management Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Scope Review

<!-- Check whether user intent, acceptance criteria, and scope are concrete enough. -->

## User Request Coverage Review

<!-- Check whether user_request_contract.md captures every must-do, must-not-do, and completion-evidence clause without silent drops. -->

## Source Bucket Review

<!-- Check whether each clause is labeled as current_request, durable_user_preference, repo_or_code_precedent, domain_or_external_constraint, or unknown_or_open_question, and whether durable preferences are not silently converted into task requirements. -->

## Accumulated Context Resolution Review

<!-- Check whether open questions were first resolved against memory, notes/themes, notes/guardrails, notes/knowledge, notes/failures, documents, prior logs, local code, tests, and external constraints if needed. Return revise if the agent asked the user or left unknowns without this sweep. -->

## Unknown Handling Review

<!-- Check whether unknown_or_open_question appears only in deferred or escalation entries, not in active must-do, must-not-do, or completion-evidence clauses. Return escalate only when accumulated context cannot resolve a scope-changing unknown. -->

## Routing Review

<!-- Check whether workflow=<family>, skills=<...>, review=<...> are declared and whether the right specialist roles and explicit stage subagents were enabled. -->

## Context And Library Sweep Review

<!-- Check whether the required document sweep, dependency/library sweep, and existing-implementation sweep were actually performed before planning, and whether the artifacts record what was inspected. -->

## Reuse-First Review

<!-- Check whether the intake package identifies existing code, docs, and installed libraries that implementation must follow, and whether it records why reuse or extension is insufficient before any new path is proposed. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### python_review.md

# Python Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Python Findings

| File | Finding | Severity | Status |
| ---- | ------- | -------- | ------ |

## Expected Evidence

<!-- Record pyright, pytest, and ruff status or missing evidence. -->


### retrospective.md

# Retrospective

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## What Worked

<!-- Capture techniques, tools, or sequencing that helped. -->

## What Hurt

<!-- Capture friction, surprises, or process gaps. -->

## Follow-ups

<!-- Capture concrete follow-up tasks or policy changes. -->


### schedule.md

# Schedule

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex

## Stage Plan

| Stage | Owner Agent | Review Agent | Inputs | Exit Criteria | Status |
| ----- | ----------- | ------------ | ------ | ------------- | ------ |
| context-and-scope | parent codex | parent document-flow mindset | user request, README head, preference notes | top-of-file wording and scope are fixed | complete |
| implementation | parent codex | parent change-review mindset | README head block style, resolved clauses | README head contains the new warning with both subagent and skill startup requirements | complete |
| validation-and-closeout | parent codex | parent final-review mindset | README diff, docs checks, run bundle | docs validation passes, artifacts are populated, commit/push complete | complete |

## Clause Coverage

| Clause ID | Covered By Stage | Review Gate | Status |
| --------- | ---------------- | ----------- | ------ |
| R-C1 | context-and-scope, implementation, validation-and-closeout | README-head wording review | complete |
| R-C2 | context-and-scope, implementation, validation-and-closeout | README-head wording review | complete |
| R-N1 | implementation, validation-and-closeout | top-of-file placement review | complete |
| R-E1 | implementation, validation-and-closeout | README diff review | complete |
| R-E2 | validation-and-closeout | docs-check evidence | complete |

## Planned Work Units

<!-- This table is the canonical task TODO surface. Keep concrete work units and statuses here until closeout. -->

| Unit ID | Clause IDs | Owner | Completion Evidence | Next Gate | Status |
| ------- | ---------- | ----- | ------------------- | --------- | ------ |
| W1 | R-C1,R-C2 | codex | resolved clause mapping and README-head wording decision | implementation | complete |
| W2 | R-C1,R-C2,R-N1,R-E1 | codex | patched `README.md` | validation | complete |
| W3 | R-E2 | codex | passing docs validation plus commit/push evidence | closeout | complete |

## Task Completion Boundary

- No user-facing completion before the README head carries the new rule, docs validation passes, and the task artifacts and commit/push evidence are recorded.

## Explicit Subagents

- none; this is a single-file repo-local doc edit with one write scope, so parent direct handling is sufficient

## Reuse And Continuity Constraints

- preserve the existing README top note style using `> [!IMPORTANT]`
- keep the wording direct and operational, matching the repo's existing runtime instructions

## Risks

- the new warning must stay short enough for the README head but still cover both subagents and skills
- kickoff was initially blocked from automatic ensure-latest because the worktree carried a pre-existing shared-memory diff


### schedule_review.md

# Schedule Review

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Stage Order Review

<!-- Check stage ordering, dependency realism, and rollback points. -->

## Reviewer Separation Review

<!-- Check that plan review, detailed design review, and document flow review are assigned to different agents. -->

## Subagent Adequacy Review

<!-- Check that the chosen subagents are appropriate for requirements, research, planning, design, and implementation. -->

## Completion Boundary Review

<!-- Check that the schedule separates task-level completion from chunks, slices, checkpoints, and subpasses. Return revise if user-facing completion can unlock before all active clauses and planned work units are resolved. -->

## Risks

<!-- Note schedule risks or sequencing issues. -->

## Revision Loop

<!-- Record which stage the planner must revisit, what must change, and what blocks approval. -->

## Decision

<!-- Record approve, revise, or escalate. -->


### team_manifest.yaml

run:
  id: 20260423-140741-document-readme-preflight-requirements-f
  task: 'document README preflight requirements for subagent and skill startup'
  owner: 'codex'
  created_at_utc: 2026-04-23T14:07:41Z
  report_dir: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f'
  workspace_root: '/mnt/l/workspace/project_template'
  team_config: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/agents_config.json'
  team_runtime: '/mnt/l/workspace/project_template/vendor/agent-canon/tools/agent_tools/agent_team.py'
  task_catalog: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/task_catalog.yaml'
  communication_protocol: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/COMMUNICATION_PROTOCOL.md'
  cross_cutting_document_packet:
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
      rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
      rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
    - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
      rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
      rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
      rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
    - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
      rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
      rationale: 'cross_cutting_doc:notes/guardrails/README.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
      rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
    - path: '/mnt/l/workspace/project_template/docker/README.md'
      rationale: 'cross_cutting_doc:docker/README.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
      rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
    - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
      rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
roles:
  - id: manager
    activation: always
    status: pending
    codex_agents:
      - requirements_organizer
    owns:
      - user_intent_capture
      - acceptance_criteria
      - user_request_traceability
      - requirement_source_bucket_tracking
      - ambiguity_tracking
      - context_sweep
      - library_sweep
      - planning
      - routing_declaration
      - scope_locking
      - specialist_activation
      - permission_decisions
      - delegation
      - escalation
      - cross_role_handoffs
    required_outputs:
      - intent_brief.md
      - user_request_contract.md
      - schedule.md
      - work_log.md
      - team_manifest.yaml
      - decision_log.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The manager records intake, source-bucketed user request clauses, context sweep, library sweep, routing declarations, the canonical task TODO schedule, the run-local work log, and decisions only in the run artifact bundle.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/decision_log.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/intent_brief.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/team_manifest.yaml'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/work_log.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Requirements and planning start from explicit documented clauses and stage plan.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/intent_brief.md'
          rationale: 'run artifact:intent_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: manager_reviewer
    activation: always
    status: pending
    codex_agents:
      - manager_reviewer
    owns:
      - scope_review
      - acceptance_review
      - source_bucket_review
      - accumulated_context_resolution_review
      - unknown_handling_review
      - routing_review
    required_outputs:
      - management_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The manager reviewer approves or challenges scope, acceptance criteria, source-bucket separation, and specialist activation.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/management_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: designer
    activation: always
    status: pending
    codex_agents:
      - detailed_designer
    owns:
      - solution_design
      - module_boundary_design
      - change_plan
      - detailed_design_documentation
      - existing_code_reuse_plan
      - style_continuity_plan
      - identifier_naming_plan
    required_outputs:
      - design_brief.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The designer produces the detailed design document before coding begins, including reuse-first choices, identifier naming plan, and the existing writing/style conventions to follow.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Detailed design must read upstream documented requirements and waterfall rules before design begins.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/intent_brief.md'
          rationale: 'run artifact:intent_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/canonical/CODEX_WORKFLOW.md'
          rationale: 'workspace doc:agents/canonical/CODEX_WORKFLOW.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: design_reviewer
    activation: always
    status: pending
    codex_agents:
      - detailed_design_reviewer
    owns:
      - design_review
      - risk_review
      - simplicity_review
      - implementation_readiness_review
      - reuse_conformity_review
      - identifier_naming_review
    required_outputs:
      - design_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The design reviewer independently checks the detailed design document, implementation readiness, identifier naming plan, and whether existing code, naming, and writing style are being followed. This is the most important pre-implementation review gate.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Design review checks the same upstream packet and the resulting design brief.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: document_flow_reviewer
    activation: always
    status: pending
    codex_agents:
      - document_flow_reviewer
    owns:
      - top_down_readability_review
      - section_order_review
      - term_introduction_review
      - reader_path_review
      - document_coherence_review
    required_outputs:
      - document_flow_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The document-flow reviewer reads the document linearly from the top and checks whether a first reader can follow the meaning without backtracking. It stays separate from the design reviewer.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/document_flow_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: test_designer
    activation: static_test_design_needed
    status: pending
    codex_agents:
      - test_designer
    owns:
      - static_path_survey
      - boundary_case_design
      - adversarial_case_design
      - failure_mode_inventory
      - regression_test_plan
    required_outputs:
      - test_plan.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The test designer statically analyzes the approved design and existing code paths, then records the nastiest edge cases, failure modes, and regression-focused test plan before implementation expands.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/test_plan.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Test design derives cases from the approved design packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: implementer
    activation: always
    status: pending
    codex_agents:
      - spark_worker
      - worker
    owns:
      - code_and_docs_edits
      - local_validation
      - reuse_first_implementation
      - approved_naming_followthrough
    required_outputs:
      - decision_log.md
      - work_log.md
    write_policy:
      mode: worktree_scope_plus_artifacts
      requires_worktree_scope: true
      notes: 'The implementer is the only role allowed to modify repository files, and only inside WORKTREE_SCOPE.md editable directories. It must extend existing code, mirror existing style, follow approved naming before introducing any new pattern, and keep the run-local work log current as implementation progresses.'
      unresolved_reason: 'WORKTREE_SCOPE.md is required but was not found in the workspace root.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/decision_log.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/work_log.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: true
      notes: 'Implementation must read and cite the approved design packet before editing.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/document_flow_review.md'
          rationale: 'run artifact:document_flow_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/canonical/CODEX_WORKFLOW.md'
          rationale: 'workspace doc:agents/canonical/CODEX_WORKFLOW.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: change_reviewer
    activation: always
    status: pending
    codex_agents:
      - reviewer
      - python_reviewer
      - cpp_reviewer
    owns:
      - implementation_review
      - regression_review
      - design_guardrails
    required_outputs:
      - change_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The implementation reviewer checks each coding chunk, verifies request-clause coverage for that chunk, records fix-now findings, and may only update review artifacts.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/change_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Checkpoint review verifies that implementation cited the approved packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/change_review.md'
          rationale: 'run artifact:change_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: final_reviewer
    activation: always
    status: pending
    codex_agents:
      - reviewer
      - project_reviewer
    owns:
      - final_independent_review
      - ship_blockers
      - risk_summary
    required_outputs:
      - final_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The final reviewer performs an independent ship decision, must reject partial spec-to-product coverage or unapplied fix-now review findings, and remains artifact-only.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/final_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Final review verifies whole-request traceability back to the approved packet.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_brief.md'
          rationale: 'run artifact:design_brief'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/design_review.md'
          rationale: 'run artifact:design_review'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/test_plan.md'
          rationale: 'run artifact:test_plan'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/final_review.md'
          rationale: 'run artifact:final_review'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'workspace doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: verifier
    activation: always
    status: pending
    owns:
      - ci_execution
      - quality_gates
    required_outputs:
      - verification.txt
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Verification may update only the verification artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/verification.txt'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: auditor
    activation: always
    status: pending
    owns:
      - evidence_capture
      - closeout
      - retrospective
    required_outputs:
      - closeout_gate.md
      - retrospective.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Audit closeout is recorded in the closeout gate and retrospective artifacts. The auditor may unlock completion only after spec_product_coverage_complete=yes and review_findings_integrated=yes are evidenced.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/closeout_gate.md'
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/retrospective.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: scheduler
    activation: explicit_execution_plan_required
    status: pending
    codex_agents:
      - execution_planner
    owns:
      - execution_plan
      - dependency_tracking
      - delivery_checkpoints
      - subagent_stage_plan
      - validation_sequence_plan
    required_outputs:
      - schedule.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'Execution planning stays in the report bundle and must assign explicit stage owners, review separation, and subagent activation before detailed design begins.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      notes: 'Scheduling reads explicit requirement and plan surfaces.'
      read_before_work:
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/user_request_contract.md'
          rationale: 'run artifact:user_request_contract'
        - path: '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule.md'
          rationale: 'run artifact:schedule'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/implementation-waterfall-workflow.md'
          rationale: 'workspace doc:agents/workflows/implementation-waterfall-workflow.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: schedule_reviewer
    activation: explicit_execution_plan_required
    status: pending
    codex_agents:
      - plan_reviewer
    owns:
      - execution_plan_review
      - dependency_review
      - delivery_risk_review
      - reviewer_separation_review
    required_outputs:
      - schedule_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The schedule reviewer checks execution order, reviewer separation, milestone realism, explicit stage activation, and sequencing risk. It must remain distinct from the design reviewer.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/schedule_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: docs_workflow_steward
    activation: workflow_or_adapter_docs_change_needed
    status: pending
    codex_agents:
      - docs_workflow_steward
    owns:
      - workflow_canon_review
      - adapter_surface_review
      - docs_duplication_review
      - runtime_entrypoint_cleanup_plan
    required_outputs:
      - docs_workflow_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The docs-workflow steward records canon and adapter findings only in the docs-workflow review artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/docs_workflow_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
  - id: python_reviewer
    activation: python_change_review_needed
    status: pending
    codex_agents:
      - python_reviewer
    owns:
      - pyright_review
      - pytest_review
      - ruff_review
      - python_behavior_review
    required_outputs:
      - python_review.md
    write_policy:
      mode: artifacts_only
      requires_worktree_scope: false
      notes: 'The Python reviewer records type, test, and lint findings only in the python review artifact.'
      allowed_files:
        - '/mnt/l/workspace/project_template/reports/agents/20260423-140741-document-readme-preflight-requirements-f/python_review.md'
      allowed_directories:
    document_packet:
      must_cite_before_edit: false
      read_before_work:
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/REVIEW_PROCESS.md'
          rationale: 'cross_cutting_doc:documents/REVIEW_PROCESS.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/AGENTS_COORDINATION.md'
          rationale: 'cross_cutting_doc:documents/AGENTS_COORDINATION.md'
        - path: '/mnt/l/workspace/project_template/documents/coding-conventions-python.md'
          rationale: 'cross_cutting_doc:documents/coding-conventions-python.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/documents/notes-lifecycle.md'
          rationale: 'cross_cutting_doc:documents/notes-lifecycle.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/agents/workflows/agent-learning-workflow.md'
          rationale: 'cross_cutting_doc:agents/workflows/agent-learning-workflow.md'
        - path: '/mnt/l/workspace/project_template/documents/agent-canon-subtree-migration.md'
          rationale: 'cross_cutting_doc:documents/agent-canon-subtree-migration.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/README.md'
          rationale: 'cross_cutting_doc:notes/guardrails/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/notes/guardrails/engineering_avoidances.md'
          rationale: 'cross_cutting_doc:notes/guardrails/engineering_avoidances.md'
        - path: '/mnt/l/workspace/project_template/docker/README.md'
          rationale: 'cross_cutting_doc:docker/README.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/USER_PREFERENCES.md'
          rationale: 'cross_cutting_doc:memory/USER_PREFERENCES.md'
        - path: '/mnt/l/workspace/project_template/vendor/agent-canon/memory/AGENT_PHILOSOPHY.md'
          rationale: 'cross_cutting_doc:memory/AGENT_PHILOSOPHY.md'
context_policies:
  - roles:
      - manager
      - manager_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - decision_log.md
      - team_manifest.yaml
      - management_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - researcher
      - research_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - experimenter
      - experiment_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - scheduler
      - schedule_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - schedule.md
      - schedule_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - infra_steward
      - infra_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - project_reviewer
    mode: assessment_view
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - change_review.md
      - final_review.md
    do_not_share:
      - hidden_chain_of_thought
      - private_debugging_notes
  - roles:
      - docs_workflow_steward
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - schedule.md
      - schedule_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - reproducibility_reviewer
      - scientific_computing_reviewer
      - benchmark_reviewer
      - artifact_reviewer
      - fair_data_reviewer
      - ml_science_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - experiment_log.md
      - experiment_review.md
      - change_review.md
      - final_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - designer
      - design_reviewer
      - document_flow_reviewer
      - test_designer
      - notation_definition_reviewer
      - logic_gap_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - test_plan.md
      - notation_definition_review.md
      - logic_gap_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - experimenter
      - report_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - research_notes.md
      - research_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - experiment_log.md
      - experiment_review.md
      - report_review.md
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - change_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - python_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - python_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - implementer
      - final_reviewer
    mode: isolated
    share_only:
      - intent_brief.md
      - management_review.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - notation_definition_review.md
      - logic_gap_review.md
      - research_notes.md
      - research_review.md
      - schedule.md
      - schedule_review.md
      - infra_notes.md
      - infra_review.md
      - environment_change_proposal.md
      - experiment_log.md
      - experiment_change_loop.md
      - experiment_review.md
      - change_review.md
      - final_review.md
      - diff
      - verification.txt
    do_not_share:
      - private_scratchpads
      - hidden_chain_of_thought
      - direct_session_memory
  - roles:
      - critical_guardian
    mode: assessment_view
    share_only:
      - intent_brief.md
      - design_brief.md
      - design_review.md
      - document_flow_review.md
      - change_review.md
      - final_review.md
      - experiment_log.md
      - experiment_review.md
      - research_notes.md
      - research_review.md
    do_not_share:
      - hidden_chain_of_thought
      - private_debugging_notes
quality_gates:
  - make agent-checks
  - tools/ci/pre_review.sh
  - make ci
artifacts:
  - intent_brief.md
  - user_request_contract.md
  - schedule.md
  - work_log.md
  - team_manifest.yaml
  - decision_log.md
  - management_review.md
  - design_brief.md
  - design_review.md
  - document_flow_review.md
  - test_plan.md
  - change_review.md
  - final_review.md
  - verification.txt
  - closeout_gate.md
  - retrospective.md
  - schedule_review.md
  - docs_workflow_review.md
  - python_review.md


### test_plan.md

# Test Plan

- Run ID: {\{RUN_ID}}
- Task: {\{TASK}}
- Owner: {\{OWNER}}

## Static Path Survey

<!-- Record the code paths, branches, error handling, parsing logic, and state transitions that deserve adversarial tests. -->

## Nasty Cases

| Target | Case | Why It Is Nasty | Expected Outcome | Status |
| ------ | ---- | --------------- | ---------------- | ------ |

## Regression Cases To Keep

<!-- Record previously broken or easy-to-rebreak scenarios that must become durable tests. -->

## Implementation Notes

<!-- Record where the worker must add or extend tests while mirroring existing test style. -->


### user_request_contract.md

# User Request Contract

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex
- Created At (UTC): 2026-04-23T14:07:41Z

## Gate Status

- all_clauses_resolved: yes
- forbidden_drift_detected: no
- deferred_clause_ids:
- unresolved_clause_ids:

## Requirements Resolution Sweep

- Searched `README.md`, `AGENTS.md`, `vendor/agent-canon/memory/USER_PREFERENCES.md`, `documents/SHARED_RUNTIME_SURFACES.md`, and the current README-top note style.
- Resolved from accumulated context:
  - the request is repo-local documentation, not a shared-canon workflow rewrite
  - the repo already has an `IMPORTANT` block at the README head for MCP startup, so the new rule should appear alongside it
  - the worktree was dirty at kickoff because of a pre-existing shared-memory preference note; that carryover was committed separately before closing this README task

## Resolved From Accumulated Context

| Clause ID | Resolved From | Evidence Path | Resolution | Remaining Risk |
| --------- | ------------- | ------------- | ---------- | -------------- |
| R-C1 | repo_or_code_precedent | `README.md` | add the new guidance as another top-of-file `IMPORTANT` notice rather than burying it lower in the document | none |
| R-C2 | durable_user_preference | `vendor/agent-canon/memory/USER_PREFERENCES.md` | interpret the request as requiring explicit, mechanical startup of both subagents and skills, with no silent fallback to parent-only handling | wording is concise, not a full workflow spec |

## Must-Do Clauses

| Clause ID | Source Bucket | User Wording Or Evidence | Operational Interpretation | Owner Stage | Evidence Path | Status |
| --------- | ------------- | ------------------------- | -------------------------- | ----------- | ------------- | ------ |
| R-C1 | current_request | `さぶエージェントの起動が甘いです．READMEの先頭に` | add a top-of-README warning that subagent startup must not be weak or assumed; required subagents must be explicitly and mechanically started | implementation | `README.md` | resolved |
| R-C2 | current_request | `それから，スキルも機械的に起動するように` | expand the same README-head warning so required skills are also started explicitly and mechanically, rather than implied or silently skipped | implementation | `README.md` | resolved |

## Must-Not-Do Clauses

| Clause ID | Source Bucket | Forbidden Drift | Why It Is Forbidden | Guard Stage | Evidence Path | Status |
| --------- | ------------- | --------------- | ------------------- | ----------- | ------------- | ------ |
| R-N1 | durable_user_preference | leave the new rule implicit, soft, or buried below the README entrypoint | the user explicitly asked for README-head visibility and repeatedly rejects weak startup behavior | implementation, review | `README.md` | resolved_clean |

## Completion Evidence Clauses

| Clause ID | Source Bucket | Required Evidence | Where It Must Appear | Owner Stage | Status |
| --------- | ------------- | ----------------- | -------------------- | ----------- | ------ |
| R-E1 | current_request | README head contains an explicit warning covering both subagents and skills | `README.md` | implementation, review | resolved |
| R-E2 | repo_or_code_precedent | docs validation passes after the README edit | `verification.txt` | validation | resolved |

## Source Bucket Rules

- Allowed buckets: `current_request`, `durable_user_preference`, `repo_or_code_precedent`, `domain_or_external_constraint`, `unknown_or_open_question`.
- Durable user preferences do not become task requirements unless the current request or repo evidence supports the conversion.
- Unknowns stay unresolved, deferred, or escalated; they are not converted into silent assumptions.
- Active must-do, must-not-do, and completion-evidence clauses must not use `unknown_or_open_question`; unresolved items must move to Deferred Or Rejected Clauses after the resolution sweep.
- Do not stop at the first ambiguity if accumulated notes, repo docs, local code, tests, or prior logs can resolve it without changing user intent.

## Deferred Or Rejected Clauses

| Clause ID | Reason | Escalation Or Follow-Up Path | Status |
| --------- | ------ | ---------------------------- | ------ |
| U-C1 | kickoff worktree was dirty because of a pre-existing shared-memory preference note | resolved by committing and pushing the carryover shared-memory change separately before closing this README task | resolved |

## Update Rule

- Every planning, design, implementation, and review artifact must cite the clause IDs it covers.
- If active work does not map to at least one must-do clause, stop and escalate instead of continuing.
- Closeout stays locked until every must-do and completion-evidence clause is resolved and every must-not-do clause remains clean.


### verification.txt

run_id=20260423-140741-document-readme-preflight-requirements-f
task=document README preflight requirements for subagent and skill startup
owner=codex
created_at_utc=2026-04-23T14:07:41Z
status=pass
user_completion_report=unlocked
closeout_gate_status=resolved
validation.pytest_check_bootstrap_docs=pass
validation.make_docs_check=pass
project_template_commit=2d8e8a2
project_template_push=origin/main


### work_log.md

# Work Log

- Run ID: 20260423-140741-document-readme-preflight-requirements-f
- Task: document README preflight requirements for subagent and skill startup
- Owner: codex
- Created At (UTC): 2026-04-23T14:07:41Z

## Purpose

- Keep a chronological run-local log for the README-head warning update and closeout.

## Entries

- `2026-04-23 23:07 JST | kickoff | request_clause_ids: R-C1,R-C2 | refs: user request, README.md, AGENTS.md | next: inspect README head and current worktree state`
- `2026-04-23 23:08 JST | preflight-blocked | request_clause_ids: R-C1,R-C2 | refs: bootstrap_agent_run output, dirty worktree reason from pre-existing shared-memory note | next: proceed with the README task while recording the blocked ensure-latest reason`
- `2026-04-23 23:11 JST | implementation | request_clause_ids: R-C1,R-C2,R-N1 | refs: README.md | next: run docs validation`
- `2026-04-23 23:15 JST | validation | request_clause_ids: R-E2 | refs: python3 -m pytest tests/tools/test_check_bootstrap_docs.py -q --tb=short, make docs-check | next: resolve pre-existing carryover diff, then commit/push README task`
- `2026-04-23 23:20 JST | carryover-resolved | request_clause_ids: U-C1 | refs: project_template commit 1f942e9, agent-canon commit 6596c35 | next: finalize README task artifacts and push the repo-local README change`

