# dealer-navi

대리점 방문 · 동선 관리 모바일 웹 (정적 사이트)

- 주소: https://apsmart0753-hub.github.io/dealer-navi/
- `index.html` + `data.json` 만으로 동작하는 순수 클라이언트 웹앱입니다.
- 방문 확인·코멘트·동선은 사용하는 기기의 브라우저 저장소(localStorage · IndexedDB)에만 저장됩니다.
- 기록 탭에서 JSON 백업 내보내기/불러오기를 할 수 있습니다.
- 카카오·네이버 버튼은 앱 스킴(`kakaomap://`, `nmap://`)을 먼저 시도하고, 앱이 없으면 공식 웹 지도로 연결됩니다.
