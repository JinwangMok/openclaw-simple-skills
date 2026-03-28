---
name: json-formatter
version: 1.0.0
description: >-
  Pretty-print a JSON file with configurable indentation. Use when the user
  wants to format, beautify, or validate a JSON file.
allowed-tools: Bash(python3:*)
metadata: >-
  {"openclaw":{"emoji":"📋","requires":{"bins":["python3"],"env":[]},"install":[]}}
---

# JSON Formatter / JSON 포맷터

Pretty-print any JSON file with a single command.
JSON 파일을 한 번의 명령으로 보기 좋게 포맷합니다.

## Usage / 사용법

```bash
python3 -m json.tool --indent <INDENT> <FILE_PATH>
```

**Arguments / 인수:**
| # | Name | Description | 설명 |
|---|------|-------------|------|
| 1 | FILE_PATH | Path to the JSON file | JSON 파일의 경로 |
| 2 | INDENT | Spaces per indent level (default: 2) | 들여쓰기 칸 수 (기본값: 2) |

## Example / 예시

```bash
python3 -m json.tool --indent 2 /home/user/data.json
```

**Output / 출력:**
```json
{
  "name": "example",
  "count": 42
}
```

## Success / Failure — 성공 / 실패

- **Success / 성공**: Formatted JSON output (exit code 0) — 포맷된 JSON 출력 (종료 코드 0)
- **Failure / 실패**: Error message from python3 (exit code non-zero) — python3 오류 메시지 (종료 코드 0이 아님)
