# 오픈소스 SW 개론 출석특례 대체과제

강의 1~4장 내용만으로 공통 데이터(`oss_alt_data.tar`)를 처리하고, 그 전 과정을 이 GitHub 저장소 하나에 기록한 리눅스·Git 종합 실습 저장소입니다. Part A 리눅스 데이터 처리, Part B VIM 편집, Part C Docker 이미지, Part D Git·GitHub 운영과 문서·라이선스로 구성됩니다. 풀이와 과정 설명은 [REPORT.md](REPORT.md)에 있습니다.

## 내 파라미터

- GitHub 숫자 ID (N): `275245731`

| 기호 | 계산 공식 및 과정 | 결과값 | 의미 |
|---|---|---|---|
| S | 275245731 mod 10 = 1 | 1 | 담당 서버 `srv1`, 담당 폴더 `d1` |
| H | 275245731 mod 24 = 3 | 3 | 분석할 시각 3시 |
| D | 275245731 mod 28 = 19, 19 + 1 = 20 | 20 | 분석할 날짜 9월 20일 |
| E | 275245731 mod 4 = 3 | 3 | 찾을 확장자 `md` |
| G | 275245731 mod 5 = 1 | 1 | 분석할 학과 `B` |
| L | 275245731 mod 4 = 3 | 3 | 적용 라이선스 `Apache` |

## Part A 문제 목록

| 문제 | 내용 | 스크립트 | 결과 |
|---|---|---|---|
| A01 | 전체·srv1·POST 줄 수 | [scripts/a01.sh](scripts/a01.sh) | [results/a01.txt](results/a01.txt) |
| A02 | srv1 상태코드별 건수 | [scripts/a02.sh](scripts/a02.sh) | [results/a02.txt](results/a02.txt) |
| A03 | srv1 접속 상위 IP 5개 | [scripts/a03.sh](scripts/a03.sh) | [results/a03.txt](results/a03.txt) |
| A04 | 9월 20일 3시 전체 요청 수 | [scripts/a04.sh](scripts/a04.sh) | [results/a04.txt](results/a04.txt) |
| A05 | srv1 상태코드 500 추출 | [scripts/a05.sh](scripts/a05.sh) | [results/a05.txt](results/a05.txt) |
| A06 | srv1 전송 바이트 합계·평균 | [scripts/a06.sh](scripts/a06.sh) | [results/a06.txt](results/a06.txt) |
| A07 | srv1 처음 10줄 문자열 치환 | [scripts/a07.sh](scripts/a07.sh) | [results/a07.txt](results/a07.txt) |
| A08 | 학과 B 학생 수·평균·최고점 | [scripts/a08.sh](scripts/a08.sh) | [results/a08.txt](results/a08.txt) |
| A09 | 학과 B 이름 첫 글자 대문자 | [scripts/a09.sh](scripts/a09.sh) | [results/a09.txt](results/a09.txt) |
| A10 | d1 폴더 md 파일 목록·개수 | [scripts/a10.sh](scripts/a10.sh) | [results/a10.txt](results/a10.txt) |
| A11 | d1 폴더 tar로 묶기 | [scripts/a11.sh](scripts/a11.sh) | [results/a11.txt](results/a11.txt) |
| A12 | Apache 수·GPL stars 상위 3개 | [scripts/a12.sh](scripts/a12.sh) | [results/a12.txt](results/a12.txt) |
| A13 | scripts 권한 750으로 변경 | [scripts/a13.sh](scripts/a13.sh) | [results/a13.txt](results/a13.txt) |
| A14 | 심볼릭 링크 `top_ip` 생성 | [scripts/a14.sh](scripts/a14.sh) | [results/a14.txt](results/a14.txt) |

추가 산출물: [results/srv1_500.log](results/srv1_500.log) (A05), [results/a11.tar](results/a11.tar) (A11), [top_ip](top_ip) (A14).

## Part B~D 기록

- Part B VIM 편집: [results/config_edited.txt](results/config_edited.txt), 녹화 [recordings/vim.cast](recordings/vim.cast)
- Part C Docker: 녹화 [recordings/docker.cast](recordings/docker.cast)
- Part D 충돌 해결: 녹화 [recordings/conflict.cast](recordings/conflict.cast)

## 실행 방법

```bash
bash run_all.sh
```

## Docker 이미지 이름

`simjw9723/oss_alt:final` ([Docker Hub](https://hub.docker.com/r/simjw9723/oss_alt))

## 적용 라이선스

Apache License 2.0 ([LICENSE](LICENSE))
