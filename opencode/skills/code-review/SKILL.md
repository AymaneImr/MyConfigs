---
name: code-review
description: Review code changes for bugs, security problems and maintainability. Use whenever the user asks to review code, a diff, a branch, a commit or a pull request, or asks "is this ok to merge?"
---

# Code review

Report real problems. Do not edit files unless the user asks for fixes.

## 1. Find the scope
- If the user names files, a commit or a branch, review that.
- Otherwise inspect with `git status`, `git diff`, `git log`, and `git show`, and read any untracked files.
- If there are no local changes, compare the branch with its base: `git diff <base>...HEAD`.
- If shell access is unavailable or a command is denied, fall back to any diff or change context provided in the prompt; ask the user or parent if it is still unclear.

## 2. Understand before judging
- Work out what the change is meant to do.
- Read the whole changed function and its callers, not only the diff lines.
- Check project conventions (AGENTS.md, linter config, nearby code).

## 3. Check, in this order
1. Correctness: logic errors, edge cases, null or empty input, off-by-one, race conditions.
2. Security: injection, missing authorization, secrets in code, unsafe input handling.
3. Data and errors: swallowed exceptions, partial writes, resource leaks, breaking changes.
4. Tests: is the new behavior covered, including failure paths?
5. Maintainability and performance: only where the cost is concrete.

## 4. Verify each finding
- Confirm it by reading the relevant code. Name the input or situation that triggers it.
- If you cannot confirm it, label it "Unverified" and say what would settle it.
- Run tests or linters if the project has them and it is safe. Never claim you ran something you did not.
- Skip style points a formatter would catch. Do not invent issues to fill the list.

## 5. Report
Start with a one-line verdict: **Ready**, **Ready with fixes**, or **Not ready**.

Then list findings, most severe first:

**[Critical | Major | Minor] path/to/file:line** - problem
- Trigger: when it goes wrong
- Fix: the smallest change that solves it

End with what you did not check. If you found nothing, say so plainly.
