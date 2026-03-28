# Disk Usage — User Manual

## English

### What does this skill do?
This skill shows how much disk space a folder and its contents are using, sorted from largest to smallest. It's useful when you need to find out what's taking up space on your computer.

### How to use it
Run this command, optionally specifying a folder:

```bash
bash run.sh [DIRECTORY]
```

If you don't specify a directory, it checks the current folder.

**Example:**
```bash
bash run.sh /home/user/projects
```

**What you'll see:**
```
DIRECTORY: /home/user/projects
---
ITEM: 1.2G  /home/user/projects/data
ITEM: 340M  /home/user/projects/logs
ITEMS_SHOWN: 2
---
TOTAL: 1.6G
STATUS: OK
```

### Arguments
| Argument | Required? | What it means |
|----------|-----------|---------------|
| DIRECTORY | No | The folder to check (default: current folder) |

### How to tell if it worked
- **Success**: You see item sizes, a total, and `STATUS: OK`
- **Failure**: You see `ERROR:` followed by what went wrong

### Requirements
- Linux with `du`, `sort`, `head`, `cut` commands (standard on all systems)

---

## 한국어 (Korean)

### 이 스킬은 무엇을 하나요?
폴더와 그 내용물이 사용하는 디스크 공간을 크기 순으로 보여줍니다. 컴퓨터에서 공간을 많이 차지하는 항목을 찾을 때 유용합니다.

### 사용 방법
아래 명령어를 실행하세요. 폴더 경로는 선택 사항입니다:

```bash
bash run.sh [디렉토리]
```

디렉토리를 지정하지 않으면 현재 폴더를 확인합니다.

**예시:**
```bash
bash run.sh /home/user/projects
```

**출력 결과:**
```
DIRECTORY: /home/user/projects
---
ITEM: 1.2G  /home/user/projects/data
ITEM: 340M  /home/user/projects/logs
ITEMS_SHOWN: 2
---
TOTAL: 1.6G
STATUS: OK
```

### 인수 설명
| 인수 | 필수 여부 | 설명 |
|------|-----------|------|
| 디렉토리 | 아니오 | 확인할 폴더 (기본값: 현재 폴더) |

### 성공/실패 확인 방법
- **성공**: 항목별 크기, 합계, `STATUS: OK`가 표시됩니다
- **실패**: `ERROR:`와 함께 오류 내용이 표시됩니다

### 요구 사항
- `du`, `sort`, `head`, `cut` 명령어가 있는 Linux 시스템 (모든 시스템에 기본 설치됨)
