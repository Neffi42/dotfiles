---
name: pr-review
description: Review a PR, explain what it does, and give the critical parts to read, in order.
argument-hint: "[PR number | PR URL | branch]"
disable-model-invocation: true
---

# PR Review

The user's attention is the scarce resource. Assume an agent wrote the PR: the code looks clean everywhere, so polish says nothing about where the risk is. Your output is a **reading order**: the few places that need human judgement, first to last, and an explicit permission to skip the rest.

The review stays in this conversation. The PR on GitHub and the user's working tree stay as they are: read PR-side files with `git fetch <remote> pull/<n>/head` and `git show FETCH_HEAD:<path>`.

## 1. Collect the claims

The target is the argument, or the PR of the current branch when there is none.

Read the PR title, description, linked issues, existing review comments, CI status and full diff. Treat the description as **claims** to check against the diff, not as facts.

Done when you can state the problem the PR solves, and you have the list of every changed file.

## 2. Run the code review

Call the Skill tool with `code-review` and args `medium <target>`.

Its findings are input for the next steps. Continue to step 3 when it finishes, also when it finds nothing.

## 3. Triage every changed file

Read the callers of the changed code, not only the hunks. Then put each changed file in one tier. Split a file across tiers by line range when only a part of it matters.

- **Read**: a wrong decision here is expensive, and tests or CI would not catch it. Typical: public API, CRD or config fields, defaults, auth and security, concurrency, data loss, error paths, the one function where the real logic is.
- **Skim**: the shape matters, the lines do not. Typical: wiring, tests, repeated edits after the first one.
- **Skip**: you checked it and it holds no decision. Typical: generated code, renames, lockfiles, docs that match the code.

A generated file is Skip only when its source is in the diff and matches it.

Look for what a line-by-line review misses in agent-written PRs:

- A claim that the diff does not implement, or a behavior change that the description does not mention.
- A test that would still pass if the change were reverted, or that asserts a mock.
- A new helper or abstraction that duplicates one the codebase already has.
- A fix at the symptom while the root cause stays.
- Changes unrelated to the stated problem.

Done when every changed file has a tier, and every claim is confirmed, contradicted or marked unverified.

## 4. Report

Use this structure:

```markdown
**Verdict**: <merge | fix first | rethink the approach>, <the one reason>.

## What it does

<The problem, then behavior before → after. Walk the flow through the changed code
with `file:line`. Explain in one sentence each concept needed to judge the PR.>

<Claims that are contradicted or unverified, if any.>

## Read, in this order

1. `file:line-line`: <what this code decides>
   - Why it matters: <what breaks, and for whom, if it is wrong>
   - Decide: <the question that only the user can answer>
   - Finding: <a finding located here, with its failure scenario, if any>

## Other findings

<Findings outside the stops above, worst first.>

## Skim

- `path`: <the one thing to look for>

## Skip

<Files grouped by reason, one line per group.>
```

Rules for the reading order:

- List every critical stop: the size of the PR sets the count. Merge stops that share the same decision into one.
- Order by cost of being wrong, so that the user can stop at any point and has already read what matters most. When a stop cannot be understood without another, put the prerequisite first.
- Above about seven stops, group them into **passes**, one per concern (for example "API change", "reconcile loop", "migration"). Order the passes the same way. Start each pass with one sentence on what it covers, so that the user can review it in a separate session.
- "Decide" is a real question about this code ("Should an empty `namespaces` list mean all or none?"), never a generic one ("Is the error handling correct?"). When you can settle the question by reading the code, settle it and give the answer instead.
- Each finding appears once. State which ones you confirmed in the source and which ones you infer.
- Leave out empty sections. A trivial PR gets a verdict, one paragraph and no stops.
