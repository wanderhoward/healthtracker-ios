//
//  RotationRoutine.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 한 회차(로테이션 타입)의 운동 구성. RotationRoutines.json의 한 항목.
/// 구조: RotationRoutine → RotationSection → SectionExercise → Exercise
struct RotationRoutine: Equatable, Identifiable {
    let id: Int
    let name: String                 // 사람이나 AI가 목적에 맞게 입력하는 텍스트 (예: 교정 A — 장요근)
    let focus: FocusArea             // 교정 대상 부위 (FocusArea 참조)
    let program: TrainingProgram     // 소속 프로그램 (TrainingProgram 참조)
    let sections: [RotationSection]  // 루틴을 이루는 구간들
}
