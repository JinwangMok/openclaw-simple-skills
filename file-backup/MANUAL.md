# File Backup — User Manual

## English

### What does this skill do?
This skill creates a safe backup copy of any file by adding a timestamp to the filename. It's useful when you want to save a copy of an important file before making changes, so you can always go back to the original.

### How to use it
Run this command with the file you want to back up:

```bash
bash run.sh <FILE> [BACKUP_FOLDER]
```

If you don't specify a backup folder, the backup is saved in the same folder as the original file.

**Example:**
```bash
bash run.sh /home/user/config.yaml /home/user/backups
```

**What you'll see:**
```
SOURCE: /home/user/config.yaml
BACKUP: /home/user/backups/config.yaml.backup_20260328_143022
SIZE: 1024 bytes
VERIFIED: YES
STATUS: OK
```

The backup filename includes the date and time (YYYYMMDD_HHMMSS) so you can make multiple backups without overwriting previous ones.

### Arguments
| Argument | Required? | What it means |
|----------|-----------|---------------|
| FILE | Yes | The file you want to back up |
| BACKUP_FOLDER | No | Where to save the backup (default: same folder as the file) |

### How to tell if it worked
- **Success**: You see `VERIFIED: YES` and `STATUS: OK` — the backup matches the original
- **Failure**: You see `ERROR:` followed by what went wrong

### Requirements
- Linux with `cp`, `wc`, `date` commands (standard on all systems)

---

## 한국어 (Korean)

### 이 스킬은 무엇을 하나요?
파일 이름에 타임스탬프를 추가하여 안전한 백업 복사본을 만듭니다. 중요한 파일을 변경하기 전에 원본을 저장해두고 싶을 때 유용합니다. 언제든지 원본으로 돌아갈 수 있습니다.

### 사용 방법
백업할 파일과 함께 아래 명령어를 실행하세요:

```bash
bash run.sh <파일> [백업_폴더]
```

백업 폴더를 지정하지 않으면 원본 파일과 같은 폴더에 백업이 저장됩니다.

**예시:**
```bash
bash run.sh /home/user/config.yaml /home/user/backups
```

**출력 결과:**
```
SOURCE: /home/user/config.yaml
BACKUP: /home/user/backups/config.yaml.backup_20260328_143022
SIZE: 1024 bytes
VERIFIED: YES
STATUS: OK
```

백업 파일명에 날짜와 시간(YYYYMMDD_HHMMSS)이 포함되어 이전 백업을 덮어쓰지 않고 여러 번 백업할 수 있습니다.

### 인수 설명
| 인수 | 필수 여부 | 설명 |
|------|-----------|------|
| 파일 | 예 | 백업할 파일의 경로 |
| 백업_폴더 | 아니오 | 백업 저장 위치 (기본값: 원본 파일과 같은 폴더) |

### 성공/실패 확인 방법
- **성공**: `VERIFIED: YES`와 `STATUS: OK`가 표시됩니다 — 백업이 원본과 일치합니다
- **실패**: `ERROR:`와 함께 오류 내용이 표시됩니다

### 요구 사항
- `cp`, `wc`, `date` 명령어가 있는 Linux 시스템 (모든 시스템에 기본 설치됨)
