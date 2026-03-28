# openclaw-simple-skills

A collection of simple, local-only [OpenClaw](https://clawhub.com) skills designed for reliable single-tool-call execution by small LLMs (4B parameters).

**openclaw-simple-skills**는 소형 LLM(4B 파라미터)에서 단일 도구 호출로 안정적으로 실행되도록 설계된 간단한 로컬 전용 OpenClaw 스킬 모음입니다.

## Skills / 스킬 목록

| Skill | Description | 설명 |
|-------|-------------|------|
| [word-count](./word-count/) | Count words, lines, and characters in a file | 파일의 단어, 줄, 문자 수를 셉니다 |
| [disk-usage](./disk-usage/) | Show disk usage of a directory | 디렉토리의 디스크 사용량을 표시합니다 |
| [file-finder](./file-finder/) | Find files by name pattern | 이름 패턴으로 파일을 찾습니다 |
| [text-search](./text-search/) | Search for text in files | 파일에서 텍스트를 검색합니다 |
| [file-backup](./file-backup/) | Create a timestamped backup of a file | 파일의 타임스탬프 백업을 생성합니다 |
| [json-formatter](./json-formatter/) | Pretty-print a JSON file | JSON 파일을 보기 좋게 포맷합니다 |

## Design Principles / 설계 원칙

- **Single call**: Each skill completes in exactly one Bash tool call / 각 스킬은 정확히 하나의 Bash 도구 호출로 완료
- **No network**: All skills run entirely locally / 모든 스킬은 완전히 로컬에서 실행
- **Max 2 arguments**: Simple, unambiguous CLI interfaces / 간단하고 명확한 CLI 인터페이스
- **Deterministic output**: Predictable, parseable results / 예측 가능하고 파싱 가능한 결과
- **Standard tools only**: Uses only common Linux utilities (wc, du, find, grep, cp, python3) / 일반적인 Linux 유틸리티만 사용

## License

MIT
