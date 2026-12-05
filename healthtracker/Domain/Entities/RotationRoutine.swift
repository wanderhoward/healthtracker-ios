//
//  RotationRoutine.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 한 회차(로테이션 타입)의 운동 구성. RotationTypes.json의 한 항목.
struct RotationRoutine: Equatable, Identifiable {
    let id: Int
    let code: String         // A, B, C
    let name: String         // 예: 교정 A — 장요근
    let focus: String        // 예: 장요근
    let program: String      // 예: 교정
    let exercises: [RoutineExercise]
}

/// 로테이션 안에서 처방된 운동 하나.
struct RoutineExercise: Equatable {
    let exerciseId: Int      // Exercise.id 참조
    let section: String      // 예: 집중 교정 — 장요근
    let order: Int           // 회차 안에서의 순서
    let target: String?      // 예: 2 x 좌우 8회
    let weight: String?      // 예: 20kg, 초록색 밴드, 맨몸
}
