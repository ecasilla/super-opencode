# OpenCode SuperClaude

SuperClaude's agent framework, ported to [OpenCode](https://opencode.ai). Drop-in configuration with 20 specialized agents and 28 slash commands.

## What's inside

```
.
├── agents/           # 20 subagent definitions (Markdown + YAML frontmatter)
├── commands/         # 28 slash commands
├── opencode.jsonc    # Main config (models, permissions, MCP servers)
├── AGENTS.md         # Agent/command reference (loaded as custom instructions)
└── install.sh        # One-step installer
```

## Quick start

```bash
git clone https://github.com/YOUR_USER/opencode-superclauded.git
cd opencode-superclauded
bash install.sh
```

This copies everything to `~/.config/opencode/` (backs up existing config first). Then open OpenCode and try:

```
/analyze src/
/research "WebSocket vs SSE for real-time updates"
/troubleshoot "TypeError: Cannot read properties of undefined"
```

Or install manually by copying the `agents/` and `commands/` directories into your OpenCode config.

## Agents

| Agent | Domain | Tools |
|-------|--------|-------|
| backend-architect | API design, databases, reliability | read-only |
| frontend-architect | UI/UX, WCAG, Core Web Vitals | read-only |
| system-architect | Scalable architecture, patterns | read-only |
| security-engineer | OWASP, threat modeling, compliance | read + bash |
| performance-engineer | Profiling, benchmarking, optimization | read + bash |
| deep-research-agent | Comprehensive multi-source research | read + bash + webfetch |
| deep-research | External knowledge gathering | read + bash + webfetch |
| root-cause-analyst | Evidence-based problem investigation | read + bash |
| requirements-analyst | PRDs, scope definition, user stories | read + write |
| python-expert | Production Python, SOLID, TDD | full access |
| refactoring-expert | Code quality, technical debt | read + write + edit |
| devops-architect | CI/CD, IaC, observability | full access |
| quality-engineer | Testing strategies, edge cases | full access |
| self-review | Post-implementation validation | read + bash |
| learning-guide | Progressive programming education | read + write |
| socratic-mentor | Socratic method teaching | read-only |
| technical-writer | Audience-targeted documentation | read + write + edit |
| business-panel-experts | 9-expert strategy panel | read-only |
| pm-agent | PDCA workflow, knowledge management | full access |
| repo-index | Repository indexing, context compression | read + bash |

Agents inherit the global model from `opencode.jsonc` by default. Override per-agent by adding `model:` to an agent's frontmatter.

## Commands

| Command | Description | Agent |
|---------|-------------|-------|
| `/analyze` | Code quality, security, performance analysis | current |
| `/brainstorm` | Requirements discovery via Socratic dialogue | requirements-analyst |
| `/build` | Project compilation and packaging | devops-architect |
| `/business-panel` | Multi-expert business strategy analysis | business-panel-experts |
| `/cleanup` | Dead code removal, import optimization | refactoring-expert |
| `/design` | Architecture and component design | system-architect |
| `/document` | Documentation generation | technical-writer |
| `/estimate` | Time/effort/complexity estimation | current |
| `/explain` | Code and concept explanation | learning-guide |
| `/git` | Smart Git operations | current |
| `/help` | Command reference | current |
| `/implement` | Code implementation from specs | python-expert |
| `/improve` | Code quality improvement | refactoring-expert |
| `/index-repo` | Repository indexing | repo-index |
| `/load` | Restore session context | pm-agent |
| `/pm` | Project management (PDCA) | pm-agent |
| `/recommend` | Technology recommendations | system-architect |
| `/reflect` | Post-implementation reflection | self-review |
| `/research` | Deep research with citations | deep-research-agent |
| `/save` | Save session state | pm-agent |
| `/select-tool` | Tool recommendations | current |
| `/spawn` | Delegate to subagent | current |
| `/spec-panel` | Technical specification review | current |
| `/task` | Task management | pm-agent |
| `/test` | Testing strategy and execution | quality-engineer |
| `/troubleshoot` | Problem investigation | root-cause-analyst |
| `/workflow` | Multi-step workflow orchestration | pm-agent |
| `/agent` | Agent management | current |

## Workflow patterns

**New feature:** `/brainstorm` → `/design` → `/implement` → `/test` → `/reflect`

**Bug fix:** `/troubleshoot` → `/implement` → `/test` → `/reflect`

**Code quality:** `/analyze` → `/improve` → `/cleanup` → `/test`

**Research:** `/research` → `/recommend` → `/design`

**Project kickoff:** `/index-repo` → `/brainstorm` → `/estimate` → `/workflow`

## Configuration

Edit `opencode.jsonc` to:

- Change the default model (`"model": "anthropic/claude-sonnet-4-5"`)
- Adjust global permissions (bash, edit, write)
- Enable MCP servers (Context7, Playwright, Perplexity — commented out by default)
- Add custom instructions files

## Customization

**Add a model to a specific agent** — edit the agent's frontmatter:
```yaml
---
description: ...
mode: subagent
model: anthropic/claude-haiku-4-5
---
```

**Change an agent's tool access** — toggle tools in frontmatter:
```yaml
tools:
  bash: true   # was false
  write: true  # was false
```

**Create new commands** — add a `.md` file to `commands/`:
```markdown
---
description: My custom command
agent: python-expert
---
Do the thing with $ARGUMENTS.
```

## Credits

Ported from [SuperClaude Framework](https://github.com/SuperClaude-Org/SuperClaude_Framework) using the migration approach described in [Claude Code Agents to OpenCode Agents](https://gist.github.com/RichardHightower/827c4b655f894a1dd2d14b15be6a33c0).

## License

MIT
