//
//  ExerciseMethod.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 운동 방식 (횟수형, 시간 유지형 등). ExerciseMethods.json의 항목이며 code가 식별자다.
nonisolated struct ExerciseMethod: Equatable, Identifiable {
    let code: String         // 예: REPS, HOLD, REPS_HOLD, CARDIO
    let name: String         // 예: 횟수형
    let usesSets: Bool       // 세트 수를 쓰는가
    let usesReps: Bool       // 세트별 동작 횟수를 쓰는가
    let usesSeconds: Bool    // 유지·지속 시간(초)을 쓰는가
    let usesWeight: Bool     // 무게(kg)를 쓸 수 있는가 (값은 선택)
    let usesRpe: Bool        // 운동 강도(RPE)를 쓰는가

    var id: String { code }
}
