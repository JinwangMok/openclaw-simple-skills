# Text Search — User Manual

## English

### What does this skill do?
This skill searches for a word or phrase inside all files in a folder. It shows you exactly which files contain the text and on which line. It's useful when you need to find where something is mentioned across many files.

### How to use it
Run this command with the text you want to find:

```bash
bash run.sh <PATTERN> [DIRECTORY]
```

If you don't specify a directory, it searches the current folder.

**Example:**
```bash
bash run.sh "TODO" /home/user/project
```

**What you'll see:**
```
PATTERN: TODO
DIRECTORY: /home/user/project
---
/home/user/project/main.py:12:# TODO: fix this
/home/user/project/utils.py:5:# TODO: add tests
---
MATCHES: 2
STATUS: OK
```

### Arguments
| Argument | Required? | What it means |
|----------|-----------|---------------|
| PATTERN | Yes | The word or phrase to search for |
| DIRECTORY | No | Where to search (default: current folder) |

### How to tell if it worked
- **Success**: You see matching lines with `MATCHES:` count and `STATUS: OK`
- **No matches**: `MATCHES: 0` with `STATUS: OK` (this is still a success)
- **Failure**: You see `ERROR:` followed by what went wrong

### Requirements
- Linux with `grep` command (available on virtually all systems)

---

## 한국어 (Korean)

### 이 스킬은 무엇을 하나요?
폴더 안의 모든 파일에서 특정 단어나 문구를 검색합니다. 어떤 파일의 몇 번째 줄에 해당 텍스트가 있는지 정확히 보여줍니다. 여러 파일에서 특정 내용을 찾아야 할 때 유용합니다.

### 사용 방법
찾고 싶은 텍스트와 함께 아래 명령어를 실행하세요:

```bash
bash run.sh <패턴> [디렉토리]
```

디렉토리를 지정하지 않으면 현재 폴더에서 검색합니다.

**예시:**
```bash
bash run.sh "TODO" /home/user/project
```

**출력 결과:**
```
PATTERN: TODO
DIRECTORY: /home/user/project
---
/home/user/project/main.py:12:# TODO: fix this
/home/user/project/utils.py:5:# TODO: add tests
---
MATCHES: 2
STATUS: OK
```

### 인수 설명
| 인수 | 필수 여부 | 설명 |
|------|-----------|------|
| 패턴 | 예 | 검색할 단어나 문구 |
| 디렉토리 | 아니오 | 검색할 폴더 (기본값: 현재 폴더) |

### 성공/실패 확인 방법
- **성공**: 일치하는 줄과 `MATCHES:` 수, `STATUS: OK`가 표시됩니다
- **결과 없음**: `MATCHES: 0`과 `STATUS: OK` (이것도 성공입니다)
- **실패**: `ERROR:`와 함께 오류 내용이 표시됩니다

### 요구 사항
- `grep` 명령어가 있는 Linux 시스템 (거의 모든 시스템에 기본 설치됨)
