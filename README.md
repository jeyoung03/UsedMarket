# 🛒 자유시장 (UsedMarket)

> 판매자와 구매자가 온라인 환경에서 안전하게 거래할 수 있도록 지원하는 웹 마켓플레이스 플랫폼

---

## 📅 프로젝트 개요 및 개발 일정
* **개발 기간:** 2026.03.29 ~ 2026.06.19
  * **요구사항 분석 (SRS):** 2026.03.29 ~ 2026.04.26 (기능/비기능 요구사항 및 유스케이스 정의)
  * **시스템 및 DB 설계:** 2026.04.25 ~ 2026.05.15 (아키텍처, ERD, API 및 UI 설계)
  * **프론트엔드 / 백엔드 구현:** 2026.05.15 ~ 2026.06.19

---

## 🛠 기술 스택 (Tech Stack)

| 구분 | 기술 및 버전 | 상세 용도 |
| :--- | :--- | :--- |
| **Backend** | Java (JDK 8), eGovFramework 3.8.0 (Spring MVC 4.x) | 계층형 아키텍처 기반 비즈니스 로직 및 요청 처리 |
| **ORM / DB** | MyBatis 3.3, Oracle 12c | SQL 매핑 및 관계형 데이터베이스 구축 |
| **Frontend** | JSP 2.3, HTML5, CSS3, JavaScript, jQuery 3.0 | 서버 사이드 렌더링(SSR) 및 Ajax 비동기 통신 |
| **Security** | BCrypt, Spring Interceptor, HTTP Session | 비밀번호 단방향 해시 암호화 및 역할(USER/ADMIN) 기반 접근 제어 |
| **External API** | PG사 결제 API (카카오페이 연동 / 에스크로) | 안전 거래를 위한 대금 보관 및 결제 프로세스 |
| **Server / Build** | Apache Tomcat 9, Maven | WAS 실행 환경 및 의존성 관리 |

---

## 🏗 시스템 아키텍처 및 주요 설계 의도

### 1. 계층형 MVC 아키텍처 & 표준 응답 구조
* **계층 분리:** `Controller` - `Service` - `Mapper` - `Model(VO/DTO)` 구조로 책임을 명확히 분리하여 유지보수성과 확장성을 확보했습니다.
* **표준 API 응답:** 비동기 요청 시 `ResponseEntity<T>`를 활용해 HTTP 상태 코드(`200 OK`, `500 Internal Server Error`)와 JSON 데이터를 일관된 규격으로 반환합니다.

### 2. 실시간 1:1 거래 채팅 (DB 기반 AJAX 폴링)
* 거래 진행 중인 구매자와 판매자 간 실시간 소통을 위해 `TRADE_CHAT` 테이블 기반 **AJAX 폴링(Polling)** 방식을 적용했습니다.
* **선택 이유:** 별도의 WebSocket/STOMP 브로커 서버를 구축하지 않고 기존 Spring MVC 및 Oracle 인프라만으로 안정적인 실시간 메시지 송수신(`INSERT` / `SELECT`)을 구현해 초기 구축 비용과 운영 복잡도를 낮췄습니다.

### 3. 에스크로(Escrow) 기반 안전 거래 프로세스
* **거래 상태 관리:** `상품 등록(판매중)` → `구매자 거래 신청` → `판매자 수락(거래진행중)` → `PG사 결제 및 배송` → `구매 확정(거래완료)` 단계로 상태 전이를 엄격히 제어합니다.
* 구매자가 거래 완료를 누르지 않을 경우, 7일 경과 후 자동으로 거래 완료 처리되는 예외 흐름까지 설계에 반영했습니다.

### 4. Interceptor 기반 권한 제어
* `LoginInterceptor`와 `AdminInterceptor`를 구현해 비로그인 사용자의 거래·채팅·마이페이지 접근을 차단하고, 일반(`USER`) 계정의 관리자 페이지(`/admin/**`) 접근을 원천 제한합니다.

---

## ✨ 핵심 기능 명세

* **회원 및 인증 (`MemberController`, `MypageController`)**
  * 아이디·닉네임·이메일 실시간 중복 검증 및 BCrypt 비밀번호 암호화 회원가입
  * 세션 기반 로그인/로그아웃, 회원 정보 수정, 구매·판매 내역 조회 및 계정 탈퇴
* **상품 및 안전 거래 (`TradeController`, `PayController`)**
  * 상품 등록·수정·삭제(거래 중인 상품 삭제 방지 검증 포함), 카테고리 및 키워드 검색
  * `UUID` 기반 다중 상품 이미지 업로드 및 조회
  * PG사 결제 연동 및 배송·구매 확정 단계별 상태 업데이트
* **실시간 채팅 (`ChatController`)**
  * 거래 상품(`goodsId`) 단위 1:1 채팅방 생성, 과거 채팅 내역 조회 및 실시간 메시지 송수신
* **관리자 대시보드 (`AdminController`, `NotionController`)**
  * 공지사항 등록·수정·삭제 및 메인 화면 노출
  * 전체 회원 조회, 등급(`BRONZE` 등) 및 활동 상태(활성/정지) 제재 관리

---

## 🗄 데이터베이스 설계 (ERD)

주요 테이블 5종으로 핵심 도메인을 구성했습니다.

* **`MEMBER_INFO`**: 회원 기본 정보, 암호화된 비밀번호(`MEMBERPW`), 권한(`MEMBERROLE`: USER/ADMIN), 활동 상태(`STATUS`)
* **`GOODS_INFO`**: 상품 정보, 판매자(`SELLER`)·구매자(`BUYER`) 외래키, 거래 상태(`STATUS`), 지역 정보
* **`GOODS_IMAGE`**: 상품 첨부 이미지 파일 메타데이터 (`UUID` PK, `UPLOADPATH`, `FILENAME`, `GOODSID` FK)
* **`TRADE_CHAT`**: 상품별 1:1 채팅 메시지 로그 (`CHATID` PK, `GOODSID` FK, `SENDER`, `MESSAGE`, `CREATED_AT`)
* **`ADMINPOST`**: 관리자 공지사항 게시글 (`POSTID` PK, `TITLE`, `CONTENT`, `MEMBERID` FK)

*(※ `docs/` 폴더 내 설계서 PDF에서 전체 상세 컬럼 정의서 및 아키텍처 다이어그램을 확인하실 수 있습니다.)*

---

## 📂 디렉터리 구조

```text
FreeMarket/
├── docs/                                # 프로젝트 산출물 (요구사항 명세서, 설계서, WBS)
└── src/
    ├── main/
    │   ├── java/com/shop/
    │   │   ├── controller/              # Admin, Chat, Main, Member, Mypage, Notion, Pay, Trade
    │   │   ├── service/                 # 비즈니스 로직 인터페이스 및 구현체 (*ServiceImpl)
    │   │   ├── mapper/                  # MyBatis Mapper 인터페이스
    │   │   ├── model/                   # VO 및 DTO (MemberVO, GoodsVO, PageDTO, Criteria 등)
    │   │   └── interceptor/             # LoginInterceptor, AdminInterceptor
    │   ├── resources/com/shop/mapper/   # MyBatis SQL XML 매퍼 파일
    │   └── webapp/WEB-INF/view/         # 역할/기능별 JSP 뷰 페이지 (admin, chat, member, mypage, trade)
    └── pom.xml
```
<img width="431" height="302" alt="image04" src="" />





## 실행화면
<p align="center">
  <img src="https://github.com/user-attachments/assets/16f6cf60-93cd-4763-88ab-88623bc1c38f" width="24%" />
  <img src="https://github.com/user-attachments/assets/d9b06145-ebce-4cf2-bca2-d319b22ab05f" width="24%" />
</p>
<p align="center">
  <img src="https://github.com/user-attachments/assets/7ae46d2c-81d3-4a4e-8eff-14197fea85c1" width="24%" />
 <img src="https://github.com/user-attachments/assets/556c5176-827a-49e2-ac9e-a205e8e391d7" width="24%" />
</p>

## 프로젝트 산출물(Docs)
* [ 요구사항 명세서 바로가기](./docs/자유시장_요구사항명세서.pdf)
* [ 시스템 설계서 바로가기](./docs/자유시장_설계서.pdf)
