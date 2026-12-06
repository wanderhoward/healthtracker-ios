//
//  TrainingProgram.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 훈련 프로그램 (예: 교정). TrainingPrograms.json의 항목이며 code가 식별자다.
nonisolated struct TrainingProgram: Equatable, Identifiable {
    let code: String     // 예: CORRECTION
    let name: String     // 화면에 보이는 이름

    var id: String { code }
}
