# healthtracker

개인용 운동 기록 앱으로 시작해, 궁극적으로는 AI가 운동 마스터가이드·커리큘럼을 생성하고 기록을 분석해 다음 커리큘럼을 자동으로 갱신해주는 운동 코칭 프로그램을 목표로 하는 프로젝트입니다.

이 저장소(`healthtracker`)는 iOS(Swift/SwiftUI) 클라이언트 코드를 담고 있으며, 별도의 Spring Boot + Spring AI 백엔드 저장소와 병행 개발됩니다. 앱 완성 자체보다 **Swift/iOS 및 Spring Boot/Spring AI를 실전 프로젝트로 학습하는 것**이 1차 목적이고, 포트폴리오 겸 실제 운동 기록용으로도 쓸 계획입니다.

## 기술 스택

- **언어/UI**: Swift, SwiftUI
- **아키텍처**: 클린 아키텍처(`Domain` / `Data` / `Presentation` / `App`) + `@Observable` + 리포지토리 패턴(추후 서버 전환을 고려한 저장 계층 분리)
- **테스트**: Swift Testing (TDD)
- **저장소**: 초기엔 없음(메모리 상 데이터) → SwiftData 도입 예정
- **배포 타깃**: iOS 27.2+
- **연동 예정**: Apple Watch(WatchConnectivity, HealthKit), Foundation Models(온디바이스 AI), GraphQL 기반 서버 연동

## 요구사항

- Xcode (iOS 27.2 SDK 포함 버전)
- iOS 27.2 이상 시뮬레이터 또는 실기기

## 프로젝트 구조

```
healthtracker/
├── healthtracker/          # 앱 소스 (클린 아키텍처 레이어)
│   ├── App/                # 앱 진입점 (healthtrackerApp.swift)
│   ├── Domain/             # Foundation만 사용하는 핵심 모델
│   │   ├── Entities/       # ExerciseDefinition, PrescribedExercise, SetPerformance, ExerciseLog, WorkoutSession, RotationType
│   │   └── Errors/         # ValidationError
│   ├── Data/               # 데이터 공급 계층
│   │   └── Seed/           # 시드 데이터 (RotationType+SeedData)
│   ├── Presentation/       # 화면과 표시용 로직
│   │   ├── Views/          # ContentView, RotationView
│   │   └── Formatting/     # RotationType+Display
│   └── Practice/           # 학습용 연습 코드 (L1, L4)
├── healthtrackerTests/     # Swift Testing 단위 테스트 (Domain/, Presentation/)
├── healthtrackerUITests/   # UI 테스트
└── .githooks/              # 커스텀 git hook (아래 참고)
```

의존 방향은 `Presentation → Domain ← Data`입니다.

## 학습 진행 현황

버전/회차별 세부 로드맵은 별도 학습 노트(Obsidian)에서 관리되며, 이 표는 저장소 방문자를 위한 요약입니다.

| 버전 | 상태 | 비고 |
|---|---|---|
| v1 — 로컬 트래커 (L0~L10) | 🔄 진행 중 (L0~L4 완료 · L5 예정) | 환경설정, Optional, struct/class 값·참조 타입, enum(`RotationType`), 프로토콜, 클로저, 에러 처리(`throws`/`Result`) 완료. `ExerciseDefinition`(마스터)/`PrescribedExercise`(처방)/`SetPerformance`/`ExerciseLog`/`WorkoutSession` 모델 + Swift Testing 검증 완료. L4(SwiftUI 기초): 뷰 레이아웃·모디파이어, `List`/`ForEach`, Preview로 `RotationView`(로테이션별 운동 목록) 구현. 클린 아키텍처 폴더 구조를 적용하고 표시 이름은 파라미터 테스트(TDD)로 검증. 다음은 L5(상태와 사용자 입력, 미션은 `docs/`에서 관리) |
| v1.5 — Apple Watch 컴패니언 | ⏳ 예정 | |
| v1.6 — 실시간 세션 조정 엔진 | ⏳ 예정 | 룰 기반 → Foundation Models 확장 |
| v2 — 서버 전환 | ⏳ 예정 | Spring Boot 4.0 + WebFlux + GraphQL + MongoDB Reactive |
| v3~v5 — Spring AI 기반 자동 생성/갱신 | ⏳ 예정 | 마스터가이드 생성 → 커리큘럼 생성 → 기록 분석 재생성 루프 |

> 이 섹션은 학습 단계(L-step)가 끝날 때마다 갱신됩니다.

## Git Hooks

이 저장소는 `.githooks/`에 커스텀 hook을 두고 `core.hooksPath`로 활성화합니다(클론 직후 1회 설정 필요).

```sh
git config core.hooksPath .githooks
```

- **pre-push**: 커밋되지 않은 변경사항이 있으면 push를 차단합니다.
- **post-commit**: Swift 코드가 변경된 커밋인데 이 README의 학습 진행 현황이 함께 갱신되지 않았다면 알림을 띄웁니다(차단하지 않음).
