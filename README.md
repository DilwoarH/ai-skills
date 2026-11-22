# AI Skills

Skills for Claude (Claude Code, Claude apps and the Agent SDK). Each folder holds one skill: a `SKILL.md` plus any reference files it uses.

## Skills

| Skill | What it does |
|---|---|
| [design-ideas](design-ideas/SKILL.md) | Finds design inspiration on Dribbble, Behance, Awwwards and real shipped apps, checks Apple HIG, Material and WCAG, then compares the options and recommends one with concrete specs. |

## Install

Copy a skill folder into your skills directory:

```bash
git clone https://github.com/DilwoarH/ai-skills.git
cp -r ai-skills/design-ideas ~/.claude/skills/
```

Or put it in a project's `.claude/skills/` folder to scope it to that project.
