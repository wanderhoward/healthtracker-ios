//
//  Exercise+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
@testable import healthtracker

extension Exercise {
    static var sample: Exercise = make()

    static var samples: [Exercise] = makes()

    static func make(
        id: Int = 1,
        category: ExerciseCategory = .sample,
        method: ExerciseMethod = .sample,
        focusArea: FocusArea = .sample,
        name: String = "힙 힌지 연습",
        title: String? = "힙 힌지 연습 (맨몸)",
        summary: String? = "힙 힌지 연습 (맨몸) 요약",
        videoURL: String? = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
    ) -> Exercise {
        Exercise(
            id: id,
            category: category,
            method: method,
            focusArea: focusArea,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
    }

    static func makes(
        id: Int = 1,
        category: ExerciseCategory = .sample,
        method: ExerciseMethod = .sample,
        focusArea: FocusArea = .sample,
        name: String = "힙 힌지 연습",
        title: String? = "힙 힌지 연습 (맨몸)",
        summary: String? = "힙 힌지 연습 (맨몸) 요약",
        videoURL: String? = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
    ) -> [Exercise] {
        [
            make(
                id: id,
                category: category,
                method: method,
                focusArea: focusArea,
                name: name,
                title: title,
                summary: summary,
                videoURL: videoURL
            ),
            make(
                id: 2,
                method: ExerciseMethod.samples[1],
                name: "플랭크"
            ),
            make(
                id: 3,
                method: ExerciseMethod.samples[2],
                name: "실내자전거"
            )
        ]
    }
}
