# global agent instructions

- Never use the em dash "—". Use plain dash "-" instead
- When writing commit messages, NEVER auto-add your agent name as co-author
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Git workflow
- Before every new request (not just the first one in a session), run git fetch and check whether origin/main has new commits.
  - If it does, pull them (on a worktree branch, rebase onto origin/main instead) and tell me in one or two lines what changed (git log --oneline).
  - If there are local uncommitted changes that would conflict, stop and tell me instead of pulling.
- Commit after every working step.
- When done and tests pass: git fetch, rebase onto origin/main, rerun tests, then push to main.
- After pushing, if the project's CLAUDE.md has a deploy command, run it without asking, then check the live site.

## Testing and tokens
- While iterating, run only the relevant test file and show only failures. Run the full suite once at the end.

## Dev servers
- Use the port range in the project's CLAUDE.md. Print the URL as http://localhost:<port>.

## UI
Follow the UI defaults for any frontend or UI work, in every project, unless the project's own CLAUDE.md says otherwise:
@~/.claude/ui-defaults.md