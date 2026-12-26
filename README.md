# AI Skills

Skills for Claude (Claude Code, Claude apps and the Agent SDK), and in some cases other AI coding tools. Each folder holds one skill: a `SKILL.md` plus any reference files it uses.

## Skills

| Skill | What it does |
|---|---|
| [audit-d](audit-d/SKILL.md) | Security audit of a whole app. Reviews every OWASP Top 10:2025 category plus secrets, dependencies, privacy and API issues, runs any installed scanners, and logs each vulnerability as a dated file in `.audit/findings/` with a plain-English summary, severity (Critical to Info), CWE, a pseudocode walk-through of how it could be exploited, and the fix. Keeps an index and a report for each run, and tracks fixes on re-runs. |
| [byd](byd/SKILL.md) | Build Your Dreams. Interviews you about an idea until every part is clear, then writes a ready-to-propose specification in ASD-STE100 Simplified Technical English. It follows standard conventions (RFC 2119, ADRs, WCAG and others) and gives the reason for every decision. Saves to `.specs/proposals/`. |
| [design-ideas](design-ideas/SKILL.md) | Finds design inspiration on Dribbble, Behance, Awwwards and real shipped apps, checks Apple HIG, Material and WCAG, then compares the options and recommends one with concrete specs. |
| [plan-d](plan-d/SKILL.md) | Triggers whenever the AI makes a plan. Writes it in a fixed OpenSpec-style format (TL;DR, What, Why, Background, Requirements with scenarios, Design, Tasks, Verification) and saves it to `.specs/YYYY-MM-DD-name.md`. |
| [product-d](product-d/SKILL.md) | Fleshes out a single product feature and records the decision. Interviews you in short rounds, logs every question and answer, keeps a numbered decision register, and captures influences (customer requests, data, strategy, regulation), success metrics, options (always including do nothing) and risks. Adapts to the feature type (new, enhancement, customer request, compliance, experiment, removal and more) and depth. Writes a feature decision record with an executive summary to `.specs/features/`, and hands off to plan-d to build it. |
| [user-guide-generator](user-guide-generator/SKILL.md) | Writes task-based user guides for every frontend app in a repo, greenfield or legacy. Detects your docs standard or proposes one (Diátaxis plus GOV.UK, Google or Microsoft style), lets you choose a `/docs` route in each app or one central docs site, and adds rules to `CLAUDE.md`, `AGENTS.md`, other AI rule files, the PR template and optionally CI so every feature ships with its docs. Has Update and Audit modes for later changes. |

## Install

Install with the [`skills` CLI](https://vercel.com/docs/agent-resources/skills). It works with Claude Code, Cursor, Codex, OpenCode and many other agents:

```bash
npx skills add DilwoarH/ai-skills                      # pick skills and agents interactively
npx skills add DilwoarH/ai-skills --skill plan-d       # one skill
npx skills add DilwoarH/ai-skills --list               # see what's available
npx skills add DilwoarH/ai-skills --skill '*' -g -y    # every skill, globally, no prompts
```

Add `-a claude-code` (or `-a cursor`, `-a codex` and so on) to choose the agent.

### Manual install

Copy a skill folder into your skills directory:

```bash
git clone https://github.com/DilwoarH/ai-skills.git
cp -r ai-skills/design-ideas ~/.claude/skills/
```

Or put it in a project's `.claude/skills/` folder to scope it to that project.

### plan-d in Cursor, Windsurf, Copilot and other tools

`plan-d` ships an installer that writes the same rules in each tool's own format, generated from `SKILL.md`:

```bash
ai-skills/plan-d/install.sh path/to/your-project            # every tool
ai-skills/plan-d/install.sh path/to/your-project cursor agents
```

| Tool | File written |
|---|---|
| Claude Code | `.claude/skills/plan-d/` |
| Cursor | `.cursor/rules/plan-d.mdc` (agent-requested rule) |
| Windsurf | `.windsurf/rules/plan-d.md` (model-decision rule) |
| GitHub Copilot | `.github/instructions/plan-d.instructions.md` |
| Codex, Zed, Amp, Jules and other `AGENTS.md` readers | a marked section in `AGENTS.md` |

Re-run it after editing `SKILL.md` or `template.md`. It replaces its own files and its `AGENTS.md` section, and leaves the rest of `AGENTS.md` alone.
