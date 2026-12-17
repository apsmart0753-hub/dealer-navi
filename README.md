# dealer-navi

대리점 방문 · 동선 관리 모바일 웹 (정적 사이트)

- 주소: https://apsmart0753-hub.github.io/dealer-navi/
- `index.html` + `data.json` 만으로 동작하는 순수 클라이언트 웹앱입니다.
- 방문 확인·코멘트·동선은 사용하는 기기의 브라우저 저장소(localStorage · IndexedDB)에 캐시되고, **Supabase(무료 프로젝트 `dealer-navi`, 서울 리전)와 실시간 양방향 동기화**됩니다. 같은 링크를 여는 사람끼리 동선·방문내역·회차·코멘트·녹음이 몇 초 안에 함께 반영됩니다.
  - 상단 배지: `● 실시간 동기화 연결됨` (Realtime 구독). CDN이 막히면 주기 확인으로 전환되고, 연결이 끊기면 로컬에 보관했다가 자동 재시도합니다.
  - 동기화 테이블: `navi_route`(동선), `navi_visits`(방문), `navi_cycles`(회차), `navi_comments`(코멘트) + Storage 버킷 `voice-notes`(녹음). 스키마는 `supabase-schema.sql`.
  - Supabase 주소·키는 `index.html`의 `SB_URL`·`SB_KEY`(publishable key)에 들어 있습니다.
- 기록 탭에서 JSON 백업 내보내기/불러오기를 할 수 있습니다.
- 카카오·네이버 버튼은 앱 스킴(`kakaomap://`, `nmap://`)을 먼저 시도하고, 앱이 없으면 공식 웹 지도로 연결됩니다.
