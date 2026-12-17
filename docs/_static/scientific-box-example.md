---
title: "Scientific boxes: a worked example"
bibliography: scientific-box-example.bib
---

# Introduction

Long-horizon agentic applications need instructions that outlast a single session [@Example2025]. @box:principles summarises the principles, and @box:agent-instructions shows how they can be written as compact agent instructions. Box [-@box:principles] is ordinary prose; Box 2 is a literal extract. Their lengths are compared in @tbl:sizes, and both build on earlier work [@box:agent-instructions; @Example2025].

::: {#box:principles .scientific-box}

**Seven principles for long-horizon agentic science.**

Each principle constrains what an agent may do *between* sessions, not only within one:

1. **Identity and authority:** every action is attributable to a named actor with least privilege.
2. **Durable knowledge:** findings live in the project, not in the session [@Example2025].
3. **Provenance:** results link to the exact inputs, code and parameters that produced them.
4. **Reproducible execution:** a step can be rerun from its record alone.
5. **Scoped autonomy:** checkpoints mark where a person decides.
6. **Handoff:** each session ends with a state another agent can resume.
7. **Correction:** superseded conclusions are kept, with the reason they changed.

The expected cost of a handoff grows with the unrecorded state $s$: $C \propto s^2$.

:::

| Box | Kind | Words |
|---|---|---|
| 1 | Prose | 140 |
| 2 | Literal Markdown | 420 |

: Sizes of the example boxes. {#tbl:sizes}

::: {#box:agent-instructions .scientific-box}

**Model-independent agent instructions for long-horizon agentic scientific applications.**

Extract from `AGENTS.md` operationalising the seven proposed principles. It is shown as literal Markdown: the headings, backticks and list markers are part of the text.

````markdown
## Identity and authority
- Use distinct, least-privilege identities for each agent and each tool.
- Record actor, system, session and authority with every write, for example
  `actor=agent-7 system=hpc session=2026-12-17T09:00Z authority=read-write:/projects/lhasa`.
- Never reuse a person's credentials; request a scoped token instead.

## Durable scientific knowledge
- Consolidate established and provisional findings in PROJECT.md.
- Pin evidence; preserve superseded conclusions and their history.
- Propagate transferable lessons into reviewed policy and tools.
- Treat the project, not the session or model, as the unit of cumulative scientific learning.

## Provenance
- Link every result to its inputs by content hash, e.g. `sha256:9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08`.
- Write the command that produced a file next to it:
  ```bash
  python -m pipeline.run --config configs/2026-12-17/long_horizon_agentic_scientific_applications.yaml --seed 42 --out results/run-0042/
  ```

## Reproducible execution
- Pin environments (`environment.yml`, container digest) and record them in the run log.
- A rerun from the log alone must give the same output, or the difference is a finding.

## Scoped autonomy
- Stop at a checkpoint before any irreversible, outward-facing or costly step.
- Ask one focused question; do not guess at a person's intent.
- Literal fence and reference syntax stays literal here: `:::`, `@box:principles`, `[@Example2025]`.

:::

# Not a heading: this line is inside a code block

## Handoff
- End each session with a summary: goal, state, decisions, open questions.
- Name the next action and who owns it.

## Correction
- When a conclusion changes, keep the old one, mark it superseded, and say why.
- Re-run checks that depended on it before relying on new results.
````

:::

::: {.scientific-box}

**An unnumbered aside.** A box without a `box:` label is framed but not numbered. Unknown references such as @box:missing are flagged.

:::

# References

::: {#refs}
:::
