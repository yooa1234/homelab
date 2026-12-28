# 1주차
## 12/21
- UTM에 Rocky Linux 10.3 (ARM64 Minimal) 설치
- 설치 후 ISO가 남아 있어서 설치 화면으로 다시 부팅됨 → CD/DVD 초기화로 해결
- 맥 터미널에서 SSH 접속 성공 (192.168.64.12)
- VM용 SSH 키 만들어서 GitHub 등록, 처음 접속할 때 GitHub 지문 확인
- clone 주소에 아이디를 잘못 넣어서 Repository not found → 아이디 고쳐서 해결

# 12/28
- 현재 방화벽 상태 services: cockpit dhcpv6-client ssh

### SSH 키 인증 원리
- ssh-keygen으로 맥에 개인키(id_ed25519)와 공개키(id_ed25519.pub) 생성
- ssh-copy-id로 맥 공개키를 VM의 ~/.ssh/authorized_keys에 등록
- 접속 흐름
  1. 맥이 공개키를 제시
  2. VM이 authorized_keys 명단에서 확인
  3. 맥이 이번 접속용 데이터에 개인키로 서명
  4. VM이 공개키로 서명 검증 → 로그인 허용
- 개인키는 네트워크로 보내지 않고 서명만 보냄 → 엿들어도 안전, 매번 서명이 달라 재사용 불가
- 비밀번호 방식은 비밀 자체를 보내서 무차별 대입·유출에 약함
- 처음 접속할 때 yes = 서버 호스트 키를 known_hosts에 저장 → 서버도 맥에게 자기를 증명 (양방향 확인)
- ~/.ssh는 700, authorized_keys는 600 권한이어야 SSH가 인정함
- 비밀번호 로그인 끄기는 5주차 방어 실습 때 진행 (4주차 공격 실습을 위해 지금은 켜 둠)
