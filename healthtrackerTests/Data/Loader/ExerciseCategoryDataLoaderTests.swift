//
//  ExerciseCategoryDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("ExerciseCategory DataLoader Integration Test")
struct ExerciseCategoryDataLoaderTests {

    @Test func 번들의_ExerciseCategories_json을_8개_읽는다() throws {
        // Given: 앱 번들(기본 번들)을 쓰는 로더
        let loader = ExerciseCategoryDataLoader()

        // When:  exerciseCategories()
        let exerciseCategories = try loader.exerciseCategories()

        // Then:  8개를 읽고, 첫 항목은 WARMUP이다
        #expect(exerciseCategories.count == 8)
        #expect(exerciseCategories.first?.code == "WARMUP")
    }

    @Test func code는_중복되지_않는다() throws {
        // Given: 앱 번들의 로더
        let loader = ExerciseCategoryDataLoader()

        // When:  exerciseCategories()
        let exerciseCategories = try loader.exerciseCategories()

        // Then:  code 개수와 중복을 뺀 개수가 같다
        let codes = exerciseCategories.map(\.code)
        #expect(Set(codes).count == codes.count)
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = ExerciseCategoryDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("ExerciseCategories.json")
        #expect(throws: ResourceDataError.fileNotFound("ExerciseCategories.json")) {
            try loader.exerciseCategories()
        }
    }
}
