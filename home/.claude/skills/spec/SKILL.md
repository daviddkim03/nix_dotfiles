---
name: spec
description: Turn a voice note into a spec file, then start a new Claude session to build it. Use when I dictate a feature, app or change idea.
---

slug = a short task name, lowercase with dashes (e.g. player-cards). It names the spec file, the worktree and the tmux window.

Keep every detail I said. Never add features, requirements or opinions I didn't say; list gaps as questions instead.

1. Clean up my voice note using clean.md in this folder.
2. Pick the project. If I name it, use ~/code/<name> if it exists, otherwise create it there. If I don't, match an existing repo in ~/code or ask.
   - Existing project: read its CLAUDE.md and the relevant code first.
   - New project: mkdir ~/code/<project>, git init, write CLAUDE.md (with its port range), make a first commit, run `~/.claude/bin/trust-dir ~/code/<project>` so sessions there skip the folder trust prompt, `gh repo create <project> --private --source . --push`.
3. Write ~/code/<project>/docs/<slug>.md with: Goal, Context (files and patterns to follow), Scope and out of scope, Verify (exact commands), Done when. If I attached images, describe what matters in them.
4. Ask at most 3 questions, only for things that would change the build. Then show me the full spec. Apply my changes and show it again. Do not start building until I say "go".
5. When I say "go", start a new Claude session in its own tmux window and worktree:
   `tmux new-window -n <slug> -c ~/code/<project> "~/.claude/bin/trust-dir ~/code/<project>; claude -w <slug> --model sonnet --dangerously-skip-permissions 'Read ~/code/<project>/docs/<slug>.md, copy it into docs/ here, and implement it. Follow CLAUDE.md. Run the Verify commands. Open a draft PR when done.'"`
6. Tell me the project and slug, that it's running in tmux window <slug>, and to /clear before my next idea.
