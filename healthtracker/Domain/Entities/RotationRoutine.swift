//
//  RotationRoutine.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 한 회차(로테이션 타입)의 운동 구성. RotationRoutines.json의 한 항목.
struct RotationRoutine: Equatable, Identifiable {
    let id: Int
    let code: String         // A, B, C
    let name: String         // 예: 교정 A — 장요근
    let focus: String        // 예: 장요근
    let program: String      // 예: 교정
    let exercises: [RoutineExercise]
}

/// 로테이션 안에서 처방된 운동 하나.
/// 어떤 권장 값이 채워지는지는 exercise.method의 uses 플래그가 결정한다.
struct RoutineExercise: Equatable, Identifiable {
    let id: Int
    let exercise: Exercise                      // 처방된 운동 (카탈로그 항목)
    let section: String                         // 예: 집중 교정 — 장요근
    let order: Int                              // 회차 안에서의 순서
    let recommendedSets: ClosedRange<Int>?      // 권장 세트 수
    let recommendedReps: ClosedRange<Int>?      // 세트별 권장하는 동작 수
    let recommendedWeight: ClosedRange<Double>? // 권장 무게 (kg)
    let recommendedSeconds: ClosedRange<Int>?   // 권장 유지·지속 시간 (초)
    let recommendedRpe: ClosedRange<Int>?       // 권장 운동 강도 (RPE)
    let recommendedTools: [String]?             // 예: 초록색 밴드, 맨 몸
}
