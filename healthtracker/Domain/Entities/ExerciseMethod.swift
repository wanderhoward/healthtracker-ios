//
//  ExerciseMethod.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 운동 방식. 이 방식의 운동에서 어떤 값을 처방·기록하는지(uses 플래그)를 정의한다.
/// ExerciseMethods.json의 한 항목.
struct ExerciseMethod: Equatable, Identifiable {
    let id: Int
    let code: String         // 예: REPS, HOLD, REPS_HOLD, CARDIO
    let name: String         // 예: 횟수형
    let usesSets: Bool       // 세트 수를 쓰는가
    let usesReps: Bool       // 세트별 동작 횟수를 쓰는가
    let usesSeconds: Bool    // 유지·지속 시간(초)을 쓰는가
    let usesWeight: Bool     // 무게(kg)를 쓰는가
    let usesRpe: Bool        // 운동 강도(RPE)를 쓰는가
}
