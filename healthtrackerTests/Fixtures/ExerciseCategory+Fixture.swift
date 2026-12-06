//
//  ExerciseCategory+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
@testable import healthtracker

extension ExerciseCategory {
    static var sample: ExerciseCategory = make()
    
    static var samples: [ExerciseCategory] = makes()

    static func make(code: String = "WARMUP", name: String = "워밍업") -> ExerciseCategory {
        ExerciseCategory(code: code, name: name)
    }
    
    static func makes(code: String = "WARMUP", name: String = "워밍업") -> [ExerciseCategory] {
        [
            make(code: code, name: name),
            ExerciseCategory(code: "CORE_HIP", name: "코어 고관절"),
            ExerciseCategory(code: "UPPER_PULL_SCAPULA", name: "상체 당기기 견갑")
        ]
    }
}
