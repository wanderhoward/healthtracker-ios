//
//  SectionKind+Fixture.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
@testable import healthtracker

extension SectionKind {
    static var sample: SectionKind = make()

    static var samples: [SectionKind] = makes()

    static func make(code: String = "WARMUP", name: String = "워밍업") -> SectionKind {
        SectionKind(code: code, name: name)
    }

    static func makes(code: String = "WARMUP", name: String = "워밍업") -> [SectionKind] {
        [
            make(code: code, name: name),
            SectionKind(code: "MAIN", name: "메인"),
            SectionKind(code: "COOLDOWN", name: "마무리")
        ]
    }
}
