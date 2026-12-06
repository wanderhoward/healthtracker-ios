//
//  Exercise.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

/// 운동 카탈로그의 한 항목. Exercises.json의 한 항목.
struct Exercise: Equatable, Identifiable {
    let id: Int
    let type: ExerciseType       // 분류 (ExerciseType 참조)
    let method: ExerciseMethod   // 운동 방식 (ExerciseMethod 참조)
    let name: String             // 기록·검색에 쓰는 이름 (예: 글루트 브릿지)
    let title: String?           // 문서 제목 (예: 견갑 서클 (어깨 으쓱·회전))
    let summary: String?         // 한 줄 요약
    let videoURL: String?
}
