//
//  TrainingProgramDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("TrainingProgram DataLoader Integration Test")
struct TrainingProgramDataLoaderTests {

    @Test func 번들의_TrainingPrograms_json을_1개_읽는다() throws {
        // Given: 앱 번들(기본 번들)을 쓰는 로더
        let loader = TrainingProgramDataLoader()

        // When:  trainingPrograms()
        let trainingPrograms = try loader.trainingPrograms()

        // Then:  CORRECTION 1개를 읽는다
        #expect(trainingPrograms.map(\.code) == ["CORRECTION"])
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = TrainingProgramDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("TrainingPrograms.json")
        #expect(throws: ResourceDataError.fileNotFound("TrainingPrograms.json")) {
            try loader.trainingPrograms()
        }
    }
}
