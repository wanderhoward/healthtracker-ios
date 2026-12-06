//
//  RoutineExerciseDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct RoutineExerciseDTO: Decodable {
    let id: Int
    let exerciseId: Int
    let section: String
    let order: Int
    let recommendedSetsMinimum: Int?        // 최소 권장 세트 수
    let recommendedSetsMaximum: Int?        // 최대 권장 세트 수
    let recommendedRepsMinimum: Int?        // 최소 세트별 권장하는 동작 수
    let recommendedRepsMaximum: Int?        // 최대 세트별 권장하는 동작 수
    let recommendedWeightMinimum: Double?   // 최소 권장 무게 (kg)
    let recommendedWeightMaximum: Double?   // 최대 권장 무게 (kg)
    let recommendedSecondsMinimum: Int?     // 최소 권장 유지·지속 시간 (초)
    let recommendedSecondsMaximum: Int?     // 최대 권장 유지·지속 시간 (초)
    let recommendedRpeMinimum: Int?         // 최소 권장 운동 강도 (RPE)
    let recommendedRpeMaximum: Int?         // 최대 권장 운동 강도 (RPE)
    let recommendedTools: [String]?
}
