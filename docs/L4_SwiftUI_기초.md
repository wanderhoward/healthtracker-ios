# L4 — SwiftUI 기초

> 이 문서는 커밋 이력, Study Diary, 진행 메모를 근거로 **사후에 정리한 회고 문서**입니다. 미션 ③만 번호가 기록되어 있어서, 나머지는 한 일 중심으로 적었습니다.

| 항목 | 내용 |
|---|---|
| 기간 | 2026-11-29 ~ 2026-11-30 |
| 상태 | ✅ 완료 |
| 관련 커밋 | `022b696` 배포 타깃 iOS 27.2 / `75a3a72` 카드 레이아웃 연습 / `71ebbdb` 클린 아키텍처 폴더 구조 / `004625b` .DS_Store 무시 / `35d50df` RotationType 표시 이름(TDD) / `7fe9d56` RotationView(L4) / `fa652b2` README 갱신 |
| 이전 / 다음 | [L3](L3_클로저_에러처리_도메인모델.md) / [L5 미션](L5_미션.md) |

## 시작 전 점검 (2026-11-29)

- iOS 27.2 시뮬레이터 런타임을 설치하고 배포 타깃을 27.2로 올렸다. (`022b696`)
- L1~L3를 복습하고 코드 리뷰 질문 5개를 마쳤다. 리뷰에서 나온 보류 항목은 [L3](L3_클로저_에러처리_도메인모델.md)의 결정 기록에 있다.

## 배운 개념

| 개념 | 설명 |
|---|---|
| `View`와 `body` | `View`는 `struct`이고, `body: some View`가 화면을 정의한다 |
| `VStack`/`HStack`/`ZStack` | 세로·가로·겹침 배치. `spacing:`과 `alignment:`로 간격과 정렬을 잡는다 |
| 모디파이어 | **순서가 결과를 바꾼다.** 카드 모양은 `.padding()` → `.background()` → `.cornerRadius()` 순서 |
| `List`/`ForEach` | 컬렉션을 화면 목록으로. `ForEach(rotation.exercises, id: \.name)`처럼 식별자를 지정한다 |
| SF Symbols | `Image(systemName: "play.circle")` 등. 시스템 아이콘 이름으로 쓴다 |
| `#Preview` | 앱 타깃 파일에서만 동작한다. 그래서 테스트 폴더에는 둘 수 없다 |

## 결과물

### 1. 카드 레이아웃 연습 (`Practice/L4/CardPractice.swift`)

- `HStack` 안에 아이콘과 `VStack`(이름/직함/이메일)을 놓고, `.padding()` → `.background(.gray.opacity(0.15))` → `.cornerRadius(12)`로 카드를 만들었다.
- 처음에는 `.padding()`을 6곳에 붙여 여백이 과했다. **안쪽 간격은 컨테이너 `spacing:`으로, 바깥 여백은 `.padding()` 한 번**으로 정리했다.

### 2. 클린 아키텍처 폴더 구조 (`71ebbdb`)

```
healthtracker/
├── App/                healthtrackerApp.swift
├── Domain/             Foundation만 사용
│   ├── Entities/       ExerciseDefinition, PrescribedExercise, RotationType, SetPerformance, ExerciseLog, WorkoutSession
│   └── Errors/         ValidationError
├── Data/Seed/          RotationType+SeedData
├── Presentation/       Views/ ContentView, RotationView, Formatting/ RotationType+Display
└── Practice/           L1 SetRecord, L4 CardPractice (학습 연습 코드)
healthtrackerTests/     소스 구조를 미러링 (Domain/, Presentation/)
```

- 의존 방향은 `Presentation → Domain ← Data`. Domain은 UI도 저장 방식도 모른다.
- Xcode 폴더 동기화 그룹 덕분에 파일을 옮겨도 프로젝트 파일(`pbxproj`)을 고칠 필요가 없었다.
- Spring으로 비유하면 controller/service/repository 계층 분리와 같은 발상이고, 의존 방향을 도메인 쪽으로 향하게 한다는 점이 핵심이다.

### 3. 미션 ③ — 로테이션 화면 (TDD 흐름)

1. **테스트 먼저** (`35d50df`): `RotationType.displayName`을 파라미터 테스트로 정의.

   ```swift
   @Test(arguments: [(RotationType.a, "로테이션 A"), (.b, "로테이션 B"), (.c, "로테이션 C")])
   func 로테이션_표시_이름(rotation: RotationType, expected: String) {
       #expect(rotation.displayName == expected)
   }
   ```

   컴파일 에러 → 값이 틀린 빈 구현으로 실제 실패 확인 → 구현해서 초록.
2. **구현**: `Presentation/Formatting/RotationType+Display.swift`. 표시 이름은 Domain이 아니라 **Presentation**의 관심사라서 `extension`으로 Presentation 쪽에 둔다.
3. **화면** (`7fe9d56`): `RotationView`는 제목(`displayName`)과 `List`/`ForEach`로 운동 목록을 보여 주고, `videoURL`이 있으면 `play.circle` 아이콘을 붙인다(`if let`). `ContentView`는 `RotationView(rotation: .a)`만 호출한다.
4. **확인**: Preview와 iPhone 18 Pro 시뮬레이터에서 영상 아이콘이 있는 경우와 없는 경우(`nil`)를 모두 확인했다. 확인용으로 바꾼 시드(`videoURL: nil`)는 커밋 전에 되돌렸다.

### 4. 저장소 정리

- `.DS_Store`를 `.gitignore`에 추가 (`004625b`).
- README에 프로젝트 구조, 아키텍처·TDD 설명, iOS 27.2 요구사항과 진행 현황을 갱신 (`fa652b2` 등).
- 커밋은 TDD 단위(테스트 → 구현 → 화면)로 나누었다.

## 결정 기록

| 결정 | 이유 |
|---|---|
| 학습 연습 코드는 `Practice/`에 둔다 | 도메인·화면 코드와 섞지 않기 위해. `#Preview`가 앱 타깃에서만 동작하므로 소스 안에 둔다 |
| 표시 이름은 Presentation의 `extension` | 문구는 화면의 관심사이고 Domain은 UI를 모른다 |
| `videoURL`은 여전히 `String?` | 영상 열기 기능을 넣을 때 `URL`로 (L5 ⑥) |

## 완료 기준

- [x] 레이아웃과 모디파이어 연습 (카드)
- [x] `List`/`ForEach`로 운동 목록 화면
- [x] Preview와 시뮬레이터에서 동작 확인
- [x] 클린 아키텍처 폴더 구조 적용
- [x] 테스트 통과, README와 Study Diary 갱신, TDD 단위 커밋과 push
