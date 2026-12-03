# L2 — 값 타입·참조 타입, enum, 프로토콜

> 이 문서는 커밋 이력, Study Diary, 진행 메모를 근거로 **사후에 정리한 회고 문서**입니다.

| 항목 | 내용 |
|---|---|
| 기간 | 2026-07-20 |
| 상태 | ✅ 완료 |
| 관련 커밋 | `1d941f9` L2: struct/class, enum, 프로토콜·extension 학습 |
| 이전 / 다음 | [L1](L1_타입과_Optional.md) / [L3](L3_클로저_에러처리_도메인모델.md) |

## 목표

- `struct`(값 타입)와 `class`(참조 타입)의 차이를 몸으로 익힌다.
- `enum`으로 로테이션(A/B/C)을 모델링하고, 프로토콜과 `extension`을 익힌다.
- 첫 테스트(Swift Testing)를 작성한다.

## 배운 개념

| 개념 | 설명 |
|---|---|
| `struct` | 값 타입. 대입하거나 함수에 넘기면 **복사**된다. SwiftUI의 뷰와 도메인 모델의 기본 선택 |
| `class` | 참조 타입. 같은 인스턴스를 여러 곳이 공유한다. Java의 객체와 같은 동작 |
| `enum` | 경우의 수를 열거한다. `switch`가 **모든 case를 다뤘는지 컴파일러가 검사**한다 |
| 프로토콜 | Java의 interface에 해당한다 |
| `extension` | 기존 타입에 기능을 덧붙인다. 시드 데이터를 `RotationType+SeedData.swift`로 분리할 때 사용했다 |

## 결과물

| 파일 | 내용 |
|---|---|
| `Exercise.swift` (L3에서 `PrescribedExercise`로 이름 변경) | `name`, `targetSets`, `targetReps`, `videoURL: String?` |
| `RotationType.swift` | `enum RotationType: Equatable` — 로테이션 A/B/C |
| `ExerciseTests.swift` | 첫 테스트: 벤치프레스 생성 확인, 로테이션 A/B/C 동작 목록 확인 |

- 로테이션 의미: A는 코어·고관절 재활, B는 상체 당기기·견갑 안정화, C는 하체 저충격·밸런스·코어.
- 테스트 데이터는 실제 헬스장 마스터가이드의 운동을 쓴다.

## 주요 이슈: `nonisolated`와 동시성 격리

- 앱 타깃은 **Default Actor Isolation = MainActor**라서 앱 안의 모든 타입이 기본적으로 메인 스레드 전용이다. 반면 테스트 타깃은 격리가 없다.
- `RotationType`이 자동으로 얻는 `Equatable`의 `==`가 MainActor로 격리되어, 테스트에서 `==`로 비교하면 컴파일 에러(Swift 5 모드에서는 경고, 6 모드에서는 에러)가 났다.
- 해결: `RotationType`에 `nonisolated`를 붙였다. 타입을 메인 전용에서 풀어 어디서든 쓸 수 있게 한다는 뜻이다.
- 방침: 모든 모델에 일괄 적용하지 않고, **테스트가 요구할 때(새 경고가 보일 때)** 붙인다. (2026-11-29 결정. `PrescribedExercise`는 없어도 컴파일된다.)

## 완료 기준

- [x] `struct`와 `class`의 복사/공유 차이를 실험으로 확인
- [x] `enum` + `switch`로 로테이션 모델링
- [x] 프로토콜·`extension` 학습
- [x] 테스트 통과, 커밋 (`1d941f9`)

## 복습 포인트

- `struct`는 대입 시 복사, `class`는 참조 공유. ViewModel(L5 ④)은 같은 인스턴스가 유지되어야 해서 `class`를 쓴다.
- `enum`의 `switch`는 case가 하나라도 빠지면 컴파일 에러라서, 새 로테이션이 생길 때 누락을 막아 준다.
