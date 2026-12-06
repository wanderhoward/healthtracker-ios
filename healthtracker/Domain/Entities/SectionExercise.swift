//
//  SectionExercise.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 구간 안에서 처방된 운동 하나.
/// 어떤 권장 값이 채워지는지는 exercise.method의 uses 플래그가 결정한다.
struct SectionExercise: Equatable, Identifiable {
    let id: Int
    let exercise: Exercise                      // 처방된 운동 (카탈로그 항목)
    let recommendedSets: ClosedRange<Int>?      // 권장 세트 수
    let recommendedReps: ClosedRange<Int>?      // 세트별 권장하는 동작 수
    let recommendedWeight: ClosedRange<Double>? // 권장 무게 (kg)
    let recommendedSeconds: ClosedRange<Int>?   // 권장 유지·지속 시간 (초)
    let recommendedRpe: ClosedRange<Int>?       // 권장 운동 강도 (RPE)
    let recommendedTools: [String]?             // 예: 초록색 밴드, 맨 몸
    let order: Int                              // 구간 안에서의 운동 순서
}
