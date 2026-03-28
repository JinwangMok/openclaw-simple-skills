# JSON Formatter — User Manual

## English

### What does this skill do?
This skill takes a messy or compressed JSON file and reformats it so it's easy to read, with proper indentation. It also validates the file — if the JSON is invalid, it tells you. It's useful when you receive a JSON file that's hard to read or want to check if a JSON file is correct.

### How to use it
Run this command with the JSON file path:

```bash
bash run.sh <FILE> [INDENT]
```

The optional INDENT argument controls how many spaces are used for each level (default: 2).

**Example:**
```bash
bash run.sh /home/user/data.json
```

**What you'll see:**
```
FILE: /home/user/data.json
INDENT: 2
---
{
  "name": "example",
  "count": 42
}
---
OUTPUT_LINES: 4
STATUS: OK
```

### Arguments
| Argument | Required? | What it means |
|----------|-----------|---------------|
| FILE | Yes | The JSON file to format |
| INDENT | No | Spaces per indent level (default: 2) |

### How to tell if it worked
- **Success**: Formatted JSON output with `STATUS: OK`
- **Invalid JSON**: `ERROR: Invalid JSON` with details about what's wrong
- **Failure**: You see `ERROR:` followed by what went wrong

### Requirements
- Linux with `python3` installed (standard on most modern systems)

---

## 한국어 (Korean)

### 이 스킬은 무엇을 하나요?
정리되지 않거나 압축된 JSON 파일을 적절한 들여쓰기로 읽기 쉽게 다시 포맷합니다. 파일의 유효성도 검사합니다 — JSON이 잘못되었으면 알려줍니다. 읽기 어려운 JSON 파일을 받았거나 JSON 파일이 올바른지 확인하고 싶을 때 유용합니다.

### 사용 방법
JSON 파일 경로와 함께 아래 명령어를 실행하세요:

```bash
bash run.sh <파일> [들여쓰기]
```

선택 사항인 들여쓰기 인수는 각 단계에 사용할 공백 수를 지정합니다 (기본값: 2).

**예시:**
```bash
bash run.sh /home/user/data.json
```

**출력 결과:**
```
FILE: /home/user/data.json
INDENT: 2
---
{
  "name": "example",
  "count": 42
}
---
OUTPUT_LINES: 4
STATUS: OK
```

### 인수 설명
| 인수 | 필수 여부 | 설명 |
|------|-----------|------|
| 파일 | 예 | 포맷할 JSON 파일의 경로 |
| 들여쓰기 | 아니오 | 들여쓰기 칸 수 (기본값: 2) |

### 성공/실패 확인 방법
- **성공**: 포맷된 JSON 출력과 `STATUS: OK`가 표시됩니다
- **잘못된 JSON**: `ERROR: Invalid JSON`과 함께 오류 상세 내용이 표시됩니다
- **실패**: `ERROR:`와 함께 오류 내용이 표시됩니다

### 요구 사항
- `python3`이 설치된 Linux 시스템 (대부분의 최신 시스템에 기본 설치됨)
