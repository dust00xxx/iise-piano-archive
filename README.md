# IISE · Piano Archive

공개 열람 + 지정 관리자만 편집할 수 있는 피아노 신청곡 아카이브입니다.

## 파일 구성
- `index.html`: 웹사이트
- `config.js`: Supabase 공개 연결 정보와 관리자 UID
- `supabase-setup.sql`: 데이터베이스 및 파일 저장소 권한 정책

## 1. Supabase 연결 정보
`config.js`에 현재 프로젝트 URL, Publishable key, 관리자 UID가 입력되어 있습니다. 브라우저에 공개해도 되는 Publishable key만 사용합니다. Secret key 또는 service_role 키는 절대 입력하지 마세요.

## 2. 데이터베이스 설정
프로젝트에서 이미 실행한 SQL은 성공했습니다. 패키지의 `supabase-setup.sql`에는 Data API 테이블 권한도 명시되어 있습니다. 현재 프로젝트에 추가로 적용하려면 SQL Editor에서 파일 전체를 다시 실행해도 됩니다(정책은 안전하게 재생성하도록 작성되어 있습니다). 관리자 UID는 실제 계정 UID로 설정되어 있습니다.

## 3. 관리자 로그인
Supabase → Authentication → Users에 생성한 관리자 계정의 이메일과 비밀번호로 로그인합니다. 로그인한 계정의 UID가 `config.js`에 지정된 관리자 UID와 일치해야 편집 기능이 열립니다. 이메일 인증이 켜져 있다면 해당 계정의 이메일 확인이 완료되어 있어야 합니다.

## 4. GitHub Pages 배포
1. GitHub에서 새 Repository를 만듭니다.
2. 이 폴더 안의 파일 4개(`index.html`, `config.js`, `supabase-setup.sql`, `README.md`)를 저장소 루트에 올립니다.
3. Repository → Settings → Pages → Deploy from a branch → `main` / `/(root)`를 선택하고 저장합니다.
4. 배포가 완료되면 표시되는 Pages 주소로 접속합니다.

Repository가 Public이면 소스와 config.js도 공개됩니다. 이는 의도된 구성입니다. 실제 보안은 Supabase RLS 정책이 담당합니다.

## 카테고리
클래식 피아노, 뉴에이지, 모던 피아노, 영화·게임 OST, 재즈 피아노, 크로스오버, 미니멀리즘, 현대음악, 애니메이션 OST, 기타.

## 폰트
어비 마이센체 웹폰트를 CDN으로 불러옵니다. CDN 연결에 실패하면 시스템 기본 글꼴로 표시됩니다. 공식 안내: https://uhb.kr/uhbeefont/mysen/

## 악보 파일
악보는 Supabase Storage의 `scores` 버킷에 저장되며 프런트엔드에서 파일 크기를 25MB 이하로 제한합니다.
