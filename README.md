# dealer-navi

대리점 방문 · 동선 관리 모바일 웹 (정적 사이트)

- 주소: https://apsmart0753-hub.github.io/dealer-navi/
- `index.html` + `data.json` 만으로 동작하는 순수 클라이언트 웹앱입니다.
- 방문 확인·코멘트·동선은 사용하는 기기의 브라우저 저장소(localStorage · IndexedDB)에 캐시되고, **Supabase(무료 프로젝트 `dealer-navi`, 서울 리전)와 실시간 양방향 동기화**됩니다. 같은 링크를 여는 사람끼리 동선·방문내역·회차·코멘트가 몇 초 안에 함께 반영됩니다.
  - 상단 배지: `● 실시간 동기화 연결됨` (Realtime 구독). CDN이 막히면 주기 확인으로 전환되고, 연결이 끊기면 로컬에 보관했다가 자동 재시도합니다.
  - 동기화 테이블: `navi_route`(동선), `navi_visits`(방문), `navi_cycles`(회차), `navi_comments`(코멘트, 글자). 스키마는 `supabase-schema.sql`.
  - 방문 코멘트는 상세 시트의 **`🎙 말로 코멘트 입력`**(Web Speech API `SpeechRecognition`, `ko-KR`, 말하는 동안 실시간 미리보기)으로 말하면 글자로 바뀌어 입력창에 들어가고, `코멘트 저장`을 누르면 글자 코멘트로 저장됩니다(오디오 파일 생성·업로드 없음).
  - 과거 버전에서 올린 오디오 코멘트(`audio_url` · Storage 버킷 `voice-notes` · 로컬 IndexedDB)는 목록에서 그대로 재생되도록 남겨 두었습니다. 새 코멘트는 오디오를 만들지 않습니다.
  - Supabase 주소·키는 `index.html`의 `SB_URL`·`SB_KEY`(publishable key)에 들어 있습니다.
- 기록 탭에서 JSON 백업 내보내기/불러오기를 할 수 있습니다.
- 카카오·네이버 버튼은 앱 스킴(`kakaomap://`, `nmap://`)을 먼저 시도하고, 앱이 없으면 공식 웹 지도로 연결됩니다.
