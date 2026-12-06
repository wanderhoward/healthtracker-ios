//
//  ExerciseMethodDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("ExerciseMethod DataLoader Integration Test")
struct ExerciseMethodDataLoaderTests {

    @Test func 번들의_ExerciseMethods_json을_4개_읽는다() throws {
        // Given: 앱 번들(기본 번들)을 쓰는 로더
        let loader = ExerciseMethodDataLoader()

        // When:  exerciseMethods()
        let exerciseMethods = try loader.exerciseMethods()

        // Then:  REPS, HOLD, REPS_HOLD, CARDIO 4개를 이 순서로 읽는다
        #expect(exerciseMethods.map(\.code) == ["REPS", "HOLD", "REPS_HOLD", "CARDIO"])
    }

    @Test func CARDIO는_시간과_강도만_쓴다() throws {
        // Given: 앱 번들의 로더
        let loader = ExerciseMethodDataLoader()

        // When:  exerciseMethods()에서 CARDIO를 찾는다
        let exerciseMethods = try loader.exerciseMethods()
        let cardio = try #require(exerciseMethods.first { $0.code == "CARDIO" })

        // Then:  시간과 강도만 true이다
        #expect(cardio.usesSets == false)
        #expect(cardio.usesReps == false)
        #expect(cardio.usesSeconds == true)
        #expect(cardio.usesWeight == false)
        #expect(cardio.usesRpe == true)
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = ExerciseMethodDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("ExerciseMethods.json")
        #expect(throws: ResourceDataError.fileNotFound("ExerciseMethods.json")) {
            try loader.exerciseMethods()
        }
    }
}
