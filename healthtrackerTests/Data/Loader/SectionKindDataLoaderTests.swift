//
//  SectionKindDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("SectionKind DataLoader Integration Test")
struct SectionKindDataLoaderTests {

    @Test func 번들의_SectionKinds_json을_5개_읽는다() throws {
        // Given: 앱 번들(기본 번들)을 쓰는 로더
        let loader = SectionKindDataLoader()

        // When:  sectionKinds()
        let sectionKinds = try loader.sectionKinds()

        // Then:  WARMUP, MAIN, CARDIO, COOLDOWN, HABIT 5개를 이 순서로 읽는다
        #expect(sectionKinds.map(\.code) == ["WARMUP", "MAIN", "CARDIO", "COOLDOWN", "HABIT"])
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = SectionKindDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("SectionKinds.json")
        #expect(throws: ResourceDataError.fileNotFound("SectionKinds.json")) {
            try loader.sectionKinds()
        }
    }
}
