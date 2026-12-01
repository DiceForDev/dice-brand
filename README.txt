DICE BRAND SHOP — 사용 안내

사이트:
https://dicefordev.github.io/dice-brand/

이번 버전은 Supabase와 연결되어 상품·이미지·브랜드 설정이 여러 기기에서 공유됩니다.

처음 한 번만 설정:
1) Supabase Dashboard → SQL Editor를 엽니다.
2) 저장소의 supabase-setup.sql 파일을 열고 전체 내용을 복사합니다.
3) SQL Editor에 붙여넣고 Run을 한 번 누릅니다.
4) Authentication → Users에서 등록한 관리자 계정이 존재하는지 확인합니다.
5) 사이트를 새로고침한 다음 오른쪽 아래 ADMIN LOGIN으로 이메일과 비밀번호를 입력합니다.

관리자 기능:
- 로고와 메인 이미지 업로드
- 메인 제목/설명 및 ABOUT 문구 수정
- 상품 추가, 이름/가격 수정, 삭제
- 상품 앞면 이미지 1~2장, 뒷면 이미지 0~2장 업로드
- 등록된 상품과 이미지, 브랜드 설정은 Supabase에 저장되어 다른 기기에서도 표시됩니다.
- EXPORT BACKUP / IMPORT BACKUP으로 상품 데이터를 백업하거나 복원할 수 있습니다.

중요:
- GitHub Pages는 사이트 파일을 호스팅하고, Supabase는 공용 데이터/이미지/관리자 인증을 담당합니다.
- 브라우저에 들어가는 Supabase publishable key는 공개 가능한 키입니다. Secret/service_role key는 절대 HTML이나 GitHub에 올리지 마세요.
- 이 사이트에는 아직 실제 장바구니, 주문 접수, 결제, 배송/재고 관리 기능이 없습니다. 현재는 상품 카탈로그와 관리자 편집 기능입니다.
- SQL 설정을 실행하기 전에는 관리자 상품 등록/설정 저장이 정상 동작하지 않을 수 있습니다.
