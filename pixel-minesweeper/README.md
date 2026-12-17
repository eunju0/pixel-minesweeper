# ALIEN MINES

2D 도트 스타일 지뢰찾기. 빌드 없는 정적 사이트(HTML + Canvas)입니다.

- 난이도 3단계, 첫 클릭 안전, 코드(chord), 깃발 모드/길게 누르기(모바일)
- 리더보드: 기본은 브라우저 localStorage, `config.js`에 Supabase 값을 넣으면 온라인 TOP 10

## 로컬 실행
`index.html`을 열거나 `npx serve .`

## Supabase 리더보드 (선택)
1. Supabase 프로젝트 생성 후 `supabase/migrations/*.sql` 실행 (또는 `supabase db push`)
2. `config.js`에 Project URL과 anon key 입력

## 배포
Vercel에 이 폴더를 Framework "Other"로 연결 (빌드 명령 없음, 출력 디렉터리 `.`)
