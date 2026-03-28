# Small-Model Heuristic Rules for ≥90% Single-Call Success
# 소형 모델 ≥90% 단일 호출 성공률을 위한 휴리스틱 규칙

This document defines the heuristic rules that every skill in this repository
must satisfy. When all rules pass, the skill is expected to achieve ≥90%
single-call success on 4B-parameter models (e.g., Qwen3-4B-AWQ).

이 문서는 이 저장소의 모든 스킬이 충족해야 하는 휴리스틱 규칙을 정의합니다.
모든 규칙을 통과하면 4B 파라미터 모델에서 ≥90% 단일 호출 성공률을 달성할 것으로
기대됩니다.

---

## Rule Categories

### R1 — Command Brevity (명령어 간결성)

| ID | Rule | Rationale |
|----|------|-----------|
| R1.1 | The complete invocation must fit in ≤80 characters | Small models have limited generation reliability beyond short outputs |
| R1.2 | The command template must be a single line with no pipes, `&&`, or `;` | Chaining operators require planning ability that 4B models lack |
| R1.3 | The command must start with `bash run.sh` or a single well-known binary (e.g., `wc`, `grep`) | Reduces the model's search space to one known invocation pattern |

**Test**: `len(command_template) <= 80 && !contains(command, ['|', '&&', ';', '||'])`

### R2 — Argument Minimalism (인수 최소화)

| ID | Rule | Rationale |
|----|------|-----------|
| R2.1 | Maximum 2 positional arguments | Each additional argument doubles the model's error surface |
| R2.2 | No flags or named options (e.g., `--recursive`, `-n`) | Flags require the model to recall syntax; positional args follow from examples |
| R2.3 | At most 1 required argument; the second must have a sensible default | Fewer required args = fewer opportunities for the model to hallucinate a value |
| R2.4 | Arguments must be concrete nouns (file path, directory, search term) — never abstract | Concrete arguments are easier for small models to fill from user context |

**Test**: `count(required_args) <= 1 && count(total_args) <= 2 && no_flags_in_usage`

### R3 — Naming & Discoverability (이름 및 발견 가능성)

| ID | Rule | Rationale |
|----|------|-----------|
| R3.1 | Skill name must be 1-2 hyphenated common English words | Small models match tool names by token frequency; common words activate more reliably |
| R3.2 | Skill name must literally describe the action (verb-noun or noun-noun) | Avoids the model needing to infer purpose from an abstract name |
| R3.3 | The SKILL.md `description` field must be ≤15 words, starting with an action verb | Short descriptions fit in system prompts; action verbs prime correct tool selection |

**Test**: `word_count(name.split('-')) <= 2 && word_count(description) <= 15 && description.starts_with(verb)`

### R4 — Output Determinism (출력 결정성)

| ID | Rule | Rationale |
|----|------|-----------|
| R4.1 | Output must use labeled `KEY: VALUE` lines (e.g., `STATUS: OK`, `TOTAL: 1.6G`) | Structured output eliminates the need for the model to interpret free text |
| R4.2 | Final line must be `STATUS: OK` or `ERROR: <message>` | Binary success/failure removes ambiguity; the model (or harness) can pattern-match |
| R4.3 | Exit code must be 0 on success, non-zero on failure, matching STATUS line | Redundant signals (exit code + text) ensure the harness catches failures even if the model ignores output |
| R4.4 | No interactive prompts, no progress bars, no color codes | Any interactive element will hang or corrupt output in a non-TTY agent context |

**Test**: `output.last_line.matches(/^STATUS: OK$/) && exit_code == 0` (on success path)

### R5 — Error Simplicity (오류 단순성)

| ID | Rule | Rationale |
|----|------|-----------|
| R5.1 | All error messages must start with `ERROR:` prefix | Uniform prefix enables regex-based error detection without model reasoning |
| R5.2 | Error message must include the usage line | Gives the model a self-correction hint without requiring a second lookup |
| R5.3 | No partial output before errors — fail fast and fail completely | Partial output confuses small models about whether the task succeeded |

**Test**: `on_error: output.startswith('ERROR:') && output.contains('Usage:')`

### R6 — SKILL.md Context Budget (SKILL.md 컨텍스트 예산)

| ID | Rule | Rationale |
|----|------|-----------|
| R6.1 | SKILL.md total length must be ≤50 lines / ≤2000 characters | Must fit in a 4B model's effective context alongside system prompt and user query |
| R6.2 | Must include exactly one complete `Example` block with expected output | One concrete example is the primary learning signal for small models; more adds noise |
| R6.3 | YAML frontmatter `allowed-tools` must list the exact Bash command pattern | Constrains the model's tool-call generation to a known-good pattern |
| R6.4 | No conditional logic described — no "if X then Y" instructions | Small models fail at branching; every instruction must be a single linear path |

**Test**: `line_count(SKILL.md) <= 50 && char_count(SKILL.md) <= 2000 && count(example_blocks) == 1`

### R7 — Dependency Safety (의존성 안전)

| ID | Rule | Rationale |
|----|------|-----------|
| R7.1 | Only use binaries guaranteed on all modern Linux distros: `bash`, `wc`, `du`, `find`, `grep`, `cp`, `date`, `sort`, `head`, `tail`, `cut`, `cat`, `mkdir`, `python3` | Avoids runtime failures on target systems; these are POSIX/coreutils standard |
| R7.2 | No package installation steps — skill must work immediately | Install steps require multi-step execution the model cannot orchestrate |
| R7.3 | No network access: no `curl`, `wget`, `ssh`, `git clone`, `pip install` | Network calls introduce latency, auth, and non-determinism — all failure modes for small models |

**Test**: `all_binaries_in(ALLOWED_LIST) && !contains(script, ['curl','wget','pip','npm','apt','ssh'])`

---

## Composite Score

A skill passes the heuristic gate when **all 7 rule categories pass**. Each
category is binary (pass/fail). The composite formula:

```
PASS = R1 ∧ R2 ∧ R3 ∧ R4 ∧ R5 ∧ R6 ∧ R7
```

If any category fails, the skill must be revised before publication.

---

## Validation Checklist

Use this checklist when reviewing a new or modified skill:

```
[ ] R1.1  Command ≤80 chars
[ ] R1.2  No pipes or chaining in user-facing command
[ ] R1.3  Single entry point (bash run.sh or one binary)
[ ] R2.1  ≤2 positional arguments
[ ] R2.2  No flags or options
[ ] R2.3  ≤1 required argument
[ ] R2.4  Arguments are concrete nouns
[ ] R3.1  Name is 1-2 hyphenated common words
[ ] R3.2  Name literally describes the action
[ ] R3.3  Description ≤15 words, starts with verb
[ ] R4.1  KEY: VALUE output format
[ ] R4.2  Ends with STATUS: OK or ERROR: message
[ ] R4.3  Exit code matches STATUS
[ ] R4.4  No interactive/TTY elements
[ ] R5.1  Errors prefixed with ERROR:
[ ] R5.2  Error includes usage hint
[ ] R5.3  No partial output before errors
[ ] R6.1  SKILL.md ≤50 lines / ≤2000 chars
[ ] R6.2  Exactly 1 example with expected output
[ ] R6.3  allowed-tools in frontmatter
[ ] R6.4  No conditional instructions
[ ] R7.1  Only standard Linux binaries
[ ] R7.2  No install steps required
[ ] R7.3  No network access
```

---

## Empirical Basis

These heuristics are derived from known limitations of 4B-parameter language
models in tool-calling scenarios:

1. **Token generation reliability**: 4B models produce reliable output for
   ~80 tokens but degrade with longer sequences → R1 (brevity)
2. **Argument slot-filling**: Error rate scales super-linearly with argument
   count → R2 (minimalism)
3. **Tool selection accuracy**: Higher with common-word names that frequently
   appear in training data → R3 (naming)
4. **Output parsing**: Models can match `KEY: VALUE` patterns but struggle
   with free-text interpretation → R4 (determinism)
5. **Error recovery**: 4B models rarely self-correct; clear error messages
   enable harness-level retry → R5 (error simplicity)
6. **Context window utilization**: Effective context shrinks under load;
   compact docs ensure the full skill spec is attended to → R6 (context budget)
7. **Runtime assumptions**: Any missing binary or network timeout is
   unrecoverable in a single-call paradigm → R7 (dependency safety)
