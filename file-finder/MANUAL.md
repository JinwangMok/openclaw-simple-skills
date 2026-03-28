# File Finder — User Manual

## English

### What does this skill do?
This skill finds files by name in a folder and all its subfolders. You can use wildcard patterns like `*.txt` to find all text files or `report*` to find files starting with "report". It's useful when you know part of a filename but don't remember where it is.

### How to use it
Run this command with the filename pattern to search for:

```bash
bash run.sh <PATTERN> [DIRECTORY]
```

If you don't specify a directory, it searches the current folder.

**Example:**
```bash
bash run.sh "*.log" /var/log
```

**What you'll see:**
```
PATTERN: *.log
DIRECTORY: /var/log
---
/var/log/auth.log
/var/log/syslog.log
---
FOUND: 2
STATUS: OK
```

### Common patterns
| Pattern | What it finds |
|---------|---------------|
| `*.txt` | All text files |
| `*.jpg` | All JPEG images |
| `report*` | Files starting with "report" |
| `*2024*` | Files with "2024" in the name |

### Arguments
| Argument | Required? | What it means |
|----------|-----------|---------------|
| PATTERN | Yes | Filename pattern (use `*` as wildcard) |
| DIRECTORY | No | Where to search (default: current folder) |

### How to tell if it worked
- **Success**: File list with `FOUND:` count and `STATUS: OK`
- **No matches**: `FOUND: 0` with `STATUS: OK` (this is still a success)
- **Failure**: You see `ERROR:` followed by what went wrong

### Requirements
- Linux with `find`, `sort`, `head` commands (standard on all systems)

---

## 한국어 (Korean)

### 이 스킬은 무엇을 하나요?
폴더와 모든 하위 폴더에서 이름으로 파일을 찾습니다. `*.txt`처럼 와일드카드 패턴을 사용하여 모든 텍스트 파일을 찾거나, `report*`로 "report"로 시작하는 파일을 찾을 수 있습니다. 파일 이름의 일부는 알지만 위치를 모를 때 유용합니다.

### 사용 방법
검색할 파일명 패턴과 함께 아래 명령어를 실행하세요:

```bash
bash run.sh <패턴> [디렉토리]
```

디렉토리를 지정하지 않으면 현재 폴더에서 검색합니다.

**예시:**
```bash
bash run.sh "*.log" /var/log
```

**출력 결과:**
```
PATTERN: *.log
DIRECTORY: /var/log
---
/var/log/auth.log
/var/log/syslog.log
---
FOUND: 2
STATUS: OK
```

### 자주 쓰는 패턴
| 패턴 | 찾는 파일 |
|------|-----------|
| `*.txt` | 모든 텍스트 파일 |
| `*.jpg` | 모든 JPEG 이미지 |
| `report*` | "report"로 시작하는 파일 |
| `*2024*` | 이름에 "2024"가 포함된 파일 |

### 인수 설명
| 인수 | 필수 여부 | 설명 |
|------|-----------|------|
| 패턴 | 예 | 파일명 패턴 (`*`를 와일드카드로 사용) |
| 디렉토리 | 아니오 | 검색할 폴더 (기본값: 현재 폴더) |

### 성공/실패 확인 방법
- **성공**: 파일 목록과 `FOUND:` 수, `STATUS: OK`가 표시됩니다
- **결과 없음**: `FOUND: 0`과 `STATUS: OK` (이것도 성공입니다)
- **실패**: `ERROR:`와 함께 오류 내용이 표시됩니다

### 요구 사항
- `find`, `sort`, `head` 명령어가 있는 Linux 시스템 (모든 시스템에 기본 설치됨)
