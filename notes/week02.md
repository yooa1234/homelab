# 2주차
## 12/28
- Nginx 설치, 처음엔 브라우저 접속 안 됨 → firewalld에 http 추가로 해결
- php-fpm 설치, Nginx는 .php 요청을 PHP-FPM 소켓으로 넘김 (default.d/php.conf)
- info.php로 확인 후 바로 삭제 (서버 정보 노출 방지)
- MariaDB 설치, 웹용 계정에는 SELECT, INSERT 권한만 (최소 권한)
- 한글 INSERT 에러 1366 → 기본 인코딩 latin1 → utf8mb4로 변경, PHP에도 set_charset
- htmlspecialchars로 출력해서 XSS 방지
- 리버스 프록시: /app/ → 127.0.0.1:8000
- 502 Bad Gateway → SELinux가 nginx의 다른 포트 접속을 막음 → httpd_can_network_connect 허용
- 8000번 포트는 밖에서 직접 접속 안 됨 → 앱은 Nginx를 통해서만 접근 가능
- 방화벽에 열린 것: ssh, http (cockpit 제거)
