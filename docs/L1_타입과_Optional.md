# L1 — 타입과 Optional

> 이 문서는 커밋 이력, Study Diary, 진행 메모를 근거로 **사후에 정리한 회고 문서**입니다.

| 항목 | 내용 |
|---|---|
| 기간 | 2026-07 (커밋 2026-07-20) |
| 상태 | ✅ 완료 |
| 관련 커밋 | `97a019b` L1: Optional 문법 학습 - SetRecord 모델로 중량/통증 옵셔널 처리 |
| 이전 / 다음 | [L0](L0_환경설정.md) / [L2](L2_값참조타입_enum_프로토콜.md) |

## 목표

- Swift의 타입 시스템과 **Optional**을 이해한다.
- 헬스트래커의 "값이 없을 수 있는 기록"(중량, 통증)을 Optional로 표현한다.

## 배운 개념

| 개념 | 설명 |
|---|---|
| Optional (`Double?`) | "값이 없을 수 있음"을 **타입으로 표현**한다. Java의 `null`과 달리, 컴파일러가 nil 처리를 강제한다 |
| `if let` | 값이 있을 때만 안쪽을 실행하고, 꺼낸 값을 안에서 쓴다 |
| `guard let` | 값이 없으면 빠져나가고, 있으면 **아래 코드 전체**에서 꺼낸 값을 쓴다 |
| `??` | 값이 없을 때의 기본값. `weight ?? 0` |
| `?.` (옵셔널 체이닝) | 값이 있으면 접근하고, 없으면 전체가 nil |
| `!` (강제 언래핑) | nil이면 앱이 죽는다. 쓰지 않는 것을 기본으로 한다 |

Java의 `Optional<T>`와 비슷하지만, Swift는 언어 문법 수준에서 Optional을 다룬다는 점이 다르다(`if let`, `?.`, `??`).

## 결과물

- `SetRecord` 구조체: `weight: Double?`, `painLevel: Int?`
- `describe(weight:painLevel:)` 함수: 값이 있으면 `"20.0kg"`처럼, 없으면 `"미기록"`으로 문자열을 만든다.
  - `if let weight { ... } else { ... }` 형태로 언래핑하고, 소수점 한 자리는 `String(format: "%.1f", weight)`로 맞춘다.
- `ContentView`에서 호출해 화면에 표시.
- 현재 위치: `healthtracker/Practice/L1/SetRecord.swift` (L4에서 클린 아키텍처로 정리하며 학습 코드는 `Practice/`로 이동)

## 결정과 이후 변화

- 무게와 통증은 "기록하지 않은 세트"가 있을 수 있어서 Optional로 모델링했다. 이 모델은 L3에서 `SetPerformance(reps, weight: Double?, painLevel: Int?)`로 발전했다.
- 이 단계의 `SetRecord`는 학습용 코드라서 도메인에는 편입하지 않고 `Practice/L1/`에 남겼다.

## 완료 기준

- [x] `Double?`, `Int?` 선언과 nil 처리
- [x] `if let`으로 언래핑
- [x] 시뮬레이터/Preview에서 출력 확인
- [x] 커밋 (`97a019b`)

## 복습 포인트 (2026-11-29 복습에서 확인)

- `!`는 nil일 때 앱이 죽기 때문에 피한다.
- Optional은 "없음을 표현하는 타입"이다. 검증이 필요한 곳(L5 ③ 통증 범위 검증)에서 다시 만난다.
