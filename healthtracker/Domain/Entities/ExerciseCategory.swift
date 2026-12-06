//
//  ExerciseCategory.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 운동 분류 (워밍업, 코어 고관절, 상체 당기기 견갑 등). ExerciseCategories.json의 항목이며 code가 식별자다.
nonisolated struct ExerciseCategory: Equatable, Identifiable {
    let code: String     // 예: WARMUP, CORE_HIP, AEROBIC
    let name: String     // 화면에 보이는 이름

    var id: String { code }
}
