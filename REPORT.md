# 오픈소스 SW 개론 출석특례 대체과제 REPORT

## 1. Part A 풀이

각 문제별로 사용한 명령어와 조합 이유를 정리했습니다. 파라미터는 서버 srv1, 폴더 d1, 시각 3시, 날짜 9월 20일, 확장자 md, 학과 B, 라이선스 Apache입니다. access.log 파일은 날짜 시각 IP 메서드 경로 상태코드 바이트 서버 순서의 8개 필드로 이루어져 있고, 모든 스크립트는 결과를 > 또는 >>로 results/ 폴더에 저장했습니다.

 

A01: 전체 로그 줄 수, srv1 요청 수, srv1의 POST 요청 수를 각각 집계했습니다. 서버 이름은 줄 끝에 위치하므로 $로 끝을 고정했고, 요청 경로에 포함된 문자열과 섞이지 않도록 POST 앞뒤에 공백을 넣어 wc -l로 줄 수를 셌습니다.

 

A02: srv1 로그에서 6번째 필드(상태코드)를 추출한 뒤 sort | uniq -c로 상태코드별 발생 횟수를 구했습니다. uniq -c는 연속된 동일 값만 집계하므로 사전에 sort로 정렬했습니다.

A03: srv1 로그의 3번째 필드(IP)를 뽑아 집계한 다음, 횟수 기준 내림차순(sort -nr)으로 정렬하고 head -5로 상위 5개 IP만 출력했습니다.

 

A04: 날짜와 시각이 각 줄의 맨 앞에 오므로 ^2026-09-20 03: 패턴으로 시작 부분을 고정해 wc -l로 개수를 셌습니다. 서버를 기준으로 전체를 대상으로 하였기 때문에 서버는 별도로 배제하지 않았습니다.

 

A05: awk '$8 == "srv1" && $6 == "500"' data/access.log > results/srv1_500.log 다음에 wc -l, tail -n 3을 썼습니다. 서버와 상태코드는 각각 8번째, 6번째 필드라 awk 조건문 하나에 넣었습니다.

 

A06: awk '$8 == "srv1" { sum += $7; count++ } END { printf ... "%.2f" }'를 썼습니다. 7번째 필드를 누적해 합계와 평균을 소수 둘째 자리까지 구했고, 줄이 없을 경우 0으로 나누지 않게 count > 0을 확인했습니다.

 

A07: grep ' srv1$' data/access.log | head -n 10 | sed 's/ srv1$/ SERVER-1/; s/ GET / get /'을 썼습니다. srv1이 끝나는 줄만 뽑고 앞 10줄만 남긴 뒤, 서버 이름은 줄 맨 끝에서, 메서드는 앞뒤 공백을 붙여 정확히 원하는 위치만 바꿨습니다.

 

A08: grep ",B," data/scores.csv로 학과 B만 골라낸 후, awk -F','로 학생 수와 $4(midterm) 평균을 구했습니다. 최고점은 sort -t',' -k4,4nr | head -n 1로 뽑아 이름$2)과 점수를 구했습니다.

 

A09: grep ",B," data/scores.csv | awk -F',' '{print $2}' | sed 's/^./\U&/'를 사용했습니다. 이름은 2번째 필드이고, ^.으로 줄 맨 앞 한 글자만 대문자로 바꿨습니다. 파일 순서가 유지되도록 정렬은 하지 않았습니다.

 

A10: find "data/files/d1" -type f -name "*.md" | LC_ALL=C sort와 wc -l을 썼습니다. 하위 폴더까지 모두 찾으려고 find를 사용했고, 정렬 기준이 환경마다 달라지지 않게 LC_ALL=C로 고정했습니다.

 

A11: tar -cvf results/a11.tar data/files/d1 > results/a11.txt을 사용했습니다. v 옵션이 묶인 파일 목록을 출력하므로 그 결과를 리다이렉션으로 저장했습니다.

 

A12: awk -F',' '$2=="Apache"' data/licenses.csv | wc -l과 grep ',GPL,' data/licenses.csv | sort -t',' -k3,3nr | head -n 3을 썼습니다. 1장 기준에서 코드 공개 의무가 있는 라이선스는 GPL이라 GPL만 골랐고, stars는 3번째 필드라 내림차순 정렬 후 상위 3개만 뽑았습니다.

 

A13: chmod 750 scripts/*.sh와 ls -l scripts > results/a13.txt를 사용했습니다. 소유자 rwx(7), 그룹 r-x(5), 기타는 권한 없음(0)이 750입니다.

 

A14: [ -L top_ip ] || ln -s results/a03.txt top_ip와 ls -l top_ip > results/a14.txt를 썼습니다. 이미 링크가 있으면 다시 만들지 않게 조건을 걸었고, 두 번 실행해도 오류가 안 나도록 했습니다.

 

제출 전 발견하여 해결한 것

오류 메시지는 출력되지 않았으나 결과가 틀리거나 불완전하여, 발견한 후 해결한 것입니다.

- 파라미터 D 계산 오류: README 표에 D를 16으로 적었으나 275245731 mod 28 = 19이므로 D = 19 + 1 = 20이 맞습니다. echo $((275245731 % 28))로 다시 계산해 20(9월 20일)으로 정정했습니다(커밋 7e563ec).

- LICENSE가 빈 파일: wc -c LICENSE가 0바이트였습니다. cp /usr/share/common-licenses/Apache-2.0 LICENSE로 Apache-2.0 원문을 넣어 해결했습니다(커밋 a65c29b).

- 중복 데이터 업로드 : root에 data/ 외에 oss_alt_data/와 oss_alt_data.tar가 같이 올라가 있었습니다. sha256sum -c SHA256SUMS로 data/가 원본 그대로인지 확인하고, diff -r로 복사본임을 확인하고 git rm -r로 제거했습니다. (커밋 eb67ffa)

- 출력이 화면에만 나오고 results/a05.txta10.txt로 리다이렉션되지 않아 A05~A10 결과가 파일로 저장되지 않았습니다. 각 스크립트에 >와 >>를 추가했습니다(커밋 186ad3a, 8061978, e7b4f37, b861758, 3a0d909, 9d5bb34).

- 패턴이 느슨했던 스크립트: A07의 grep "srv1"은 줄의 어느 곳이라도 잡기 때문에 ' srv1$'로 줄의 끝을 고정했습니다. A09의 \b 패턴은 단어마다 대문자로 바꿔서 이름 맨 앞 한 글자만 바꾸는 s/^./\U&/로 바꿨습니다. 정렬 순서가 환경에 따라 변하지 않도록 LC_ALL=C sort로 고정했다.

- A14 링크 재생성 문제: ln -sfn은 매번 실행할 때마다 링크를 새로 만들어 ls -l top_ip의 시각이 변하고 a14.txt가 달라집니다. 링크가 없을 때만 생성하는 [ -L top_ip ] || ln -s results/a03.txt top_ip로 변경하여 재실행해도 동일한 결과가 나오도록 했습니다.

 

## 2. Part B VIM 편집

cp data/config.txt results/config_edited.txt로 복사한 뒤 vim results/config_edited.txt로 열고 아래 순서대로 수정했습니다. 편집 전체 과정을 asciinema rec --stdin recordings/vim.cast로 한 번에 녹화했습니다.

1. :set number : 줄 번호를 켜서 범위를 확인했습니다.

2. :%s/localhost/srv1.chosun.local/g : 파일 전체에서 localhost를 모두 srv1.chosun.local로 바꿨습니다.

3. :11 후 V, 9j, 이어서 :norm 0i# : 원본에서 11~20번째 줄 맨 앞에 공백 없이 #을 붙였습니다.

4. /DEPRECATED, dd, n을 반복하고 마지막에 재검색해서 E486: Pattern not found가 나오면 모두 지운 걸 확인했습니다.

5. :wq로 저장하고 종료했습니다.

이 순서로 한 이유는, 줄을 먼저 지워 버리면 줄 번호가 틀어져서 11~20번째 줄을 정확히 지정할 수 없기 때문입니다. 줄 번호가 필요한 3번을 먼저 처리하고, 그 뒤에 삭제 작업을 했습니다. 최종적으로 localhost와 DEPRECATED는 모두 사라졌고, 원본 200줄에서 194줄로 줄었습니다.

## 3. Part C Docker 이미지

이미지 이름은 simjw9723/oss_alt:final입니다. Docker 사용을 위해 sudo apt install docker.io와 sudo usermod -aG docker $USER를 했고, 비밀번호가 녹화에 남지 않도록 docker login은 미리 해 두었습니다. 이후 모든 과정은 recordings/docker.cast에 연속으로 녹화했습니다.

1. docker run -it ubuntu:24.04 bash로 컨테이너를 실행했습니다.

2. 컨테이너 내부에서 apt update, apt install -y git tree를 실행했습니다.

3. git clone https://github.com/simjw9723/oss-intro-alternative.git, cd oss-intro-alternative, bash run_all.sh, tree results로 결과를 확인했습니다.

4. exit로 나온 뒤 docker ps -a로 컨테이너 ID 09f2773c9894를 확인했습니다.

5. docker commit 09f2773c9894 simjw9723/oss_alt:final로 이미지(ID ccaeee0831dd)를 만들었습니다.

6. docker push simjw9723/oss_alt:final로 Docker Hub에 업로드했습니다.

## 4. Git 기록

작업은 main, part-a1, part-a2, part-doc, part-a3, part-b, part-c, conflict-a, conflict-b 브랜치로 나눠서 했고, 병합한 브랜치도 삭제하지 않고 원격 저장소에 그대로 뒀습니다. 커밋 메시지에는 feat:, fix:, docs: 접두어를 붙였고, git push --force는 사용하지 않았습니다.

| 종류 | 내용 | 커밋 해시 |

|---|---|---|

| fast-forward 병합 | part-doc → main | 7e563ec |

| fast-forward 병합 | part-a3 → main | a023996 |

| fast-forward 병합 | part-c → main | 4690383 |

| fast-forward 병합 | conflict-a → main | ebdbb38 |

| 3-way 병합 | part-b → main | bee2a2a |

| 충돌 해결 병합 | conflict-b → conflict-a | 8cb3dea |

| revert | c482066을 되돌림 | 00e92f5 |

- 3-way 병합: part-a3을 fast-forward로 합친 뒤에도 part-b는 이전 시점에서 분기되어 있었기 때문에 별도의 병합 커밋 bee2a2a가 만들어졌습니다.

- 충돌 해결: conflict-a와 conflict-b 브랜치에서 README.md 3번째 줄을 다르게 수정한 뒤 git merge conflict-b를 하면 CONFLICT (content): Merge conflict in README.md가 발생합니다. VIM으로 <<<<<<<, =======, >>>>>>> 마커를 지워 정리하고, git add, git commit으로 병합을 완료했습니다.

- revert: 연습용 파일을 커밋한 뒤 git revert HEAD --no-edit으로 이전 커밋을 되돌렸고, 자동 생성된 Revert "feat: revert 파일 추가" 메시지는 그대로 뒀습니다.

## 5. 라이선스 선택 근거

파라미터 L에 따라 Apache License 2.0을 선택했고, 강의자료의 세 가지 기준으로 이유를 적었습니다.

- 코드 공개 의무: 없습니다. 소스 코드를 수정해 배포해도 공개해야 할 의무가 없습니다. GPL은 공개해야 한다는 점에서 다릅니다.

- 동일 라이선스 적용: 요구하지 않습니다. 별다른 제약이 없이 원 저작권 고지와 변경 내용 표시만 지키면 파생물에 다른 라이선스를 붙일 수 있습니다.

- 상업적 이용: 허용됩니다. 기여자의 특허 사용권도 함께 제공되어 상업적으로 활용하기에 제약이 없습니다.

## 6. 막힌 문제와 해결

1) sudo 없이 apt 설치

```

E: 잠금 파일 /var/lib/dpkg/lock-frontend 파일을 열 수 없습니다 - open (13: 허가 거부)

E: Unable to acquire the dpkg frontend lock (/var/lib/dpkg/lock-frontend), are you root?

```

관리자 권한 없이 apt install을 실행해서 생긴 오류였습니다. sudo apt install -y docker.io로 해결했습니다. 이 전에 newgrp: 'docker' 그룹이 없습니다라는 메시지도 있었는데, 설치 전이라 그룹이 없던 것이었고, 설치 후에는 정상 동작했습니다.

2) git push 인증 실패

```

remote: Invalid username or token. Password authentication is not supported for Git operations.

fatal: https://github.com/simjw9723/oss-intro-alternative.git/에 대한 인증이 실패하였습니다

```

GitHub에서 push할 때 더 이상 비밀번호를 허용하지 않고 Personal Access Token만 받기 때문이었습니다. 올바른 GitHub 토큰을 비밀번호 칸에 입력해 문제를 해결했고, git config --global credential.helper 'cache --timeout=3600'로 인증을 한 시간 동안 저장하게 했습니다.

3) 컨테이너 안 git clone 주소 오타로 인해 발생한 문제

```

fatal: unable to access 'https://https://github.com/simjw9723/oss-intro-alternative.git/': Could not resolve host: https

```

주소에 https://가 두 번 들어가서 호스트 부분이 잘못 인식됐습니다. 중복된 부분을 지우고 git clone https://github.com/simjw9723/oss-intro-alternative.git로 다시 실행해 해결했습니다.

4) a14.sh 대괄호 문법 오류

```

scripts/a14.sh: 행 3번: [: ']' 빠짐

```

[ -L top_ip ]에서 대괄호 내부에 공백을 빼먹은 것이 원인이었습니다. 공백을 넣어 고치고, 두 번 실행해도 동일하게 동작하는지 확인했습니다.

5) git add 없이 commit

```

커밋하도록 정하지 않은 변경 사항:

수정함: README.md

커밋할 변경 사항을 추가하지 않았습니다 ("git add" 및/또는 "git commit -a"를 사용하십시오)

```

수정한 파일을 git add로 스테이징하지 않고 바로 git commit을 했기 때문입니다. git add README.md로 추가한 뒤 다시 커밋해서 해결했습니다.
