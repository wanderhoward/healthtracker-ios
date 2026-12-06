//
//  RotationSection.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

/// 루틴 안의 구간 (예: 워밍업, 메인, 유산소, 마무리).
struct RotationSection: Equatable, Identifiable {
    let id: Int
    let name: String                           // 구간 이름 (예: 교정 기본 블록, 집중 교정, 근력 보조)
    let sectionKind: SectionKind               // 구간 종류 (SectionKind 참조)
    let sectionExercises: [SectionExercise]    // 구간에서 처방된 운동들
    let order: Int                             // 루틴 안에서의 구간 순서
}
