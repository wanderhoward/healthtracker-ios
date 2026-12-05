//
//  ExerciseType.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 운동 분류 (워밍업, 코어 고관절, 상체 당기기 견갑 등). ExerciseTypes.json의 한 항목.
struct ExerciseType: Equatable, Identifiable {
    let id: Int
    let name: String
}
