//
//  ExerciseDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("Exercise DataLoader Integration Test")
struct ExerciseDataLoaderTests {

    @Test func 번들의_Exercises_json을_85개_읽는다() throws {
        // Given: 앱 번들의 카테고리, 방식, 부위 목록
        let exerciseCategories = try ExerciseCategoryDataLoader().exerciseCategories()
        let exerciseMethods    = try ExerciseMethodDataLoader().exerciseMethods()
        let focusAreas         = try FocusAreaDataLoader().focusAreas()
        let loader             = ExerciseDataLoader()

        // When:  exercises(exerciseCategories:exerciseMethods:focusAreas:)
        let exercises = try loader.exercises(
            exerciseCategories: exerciseCategories,
            exerciseMethods: exerciseMethods,
            focusAreas: focusAreas
        )

        // Then:  85개를 읽는다. 연결에 실패한 항목이 있으면 에러가 나므로 여기까지 오지 못한다
        #expect(exercises.count == 85)
    }

    @Test func id는_중복되지_않는다() throws {
        // Given: 앱 번들의 카테고리, 방식, 부위 목록
        let exerciseCategories = try ExerciseCategoryDataLoader().exerciseCategories()
        let exerciseMethods    = try ExerciseMethodDataLoader().exerciseMethods()
        let focusAreas         = try FocusAreaDataLoader().focusAreas()
        let loader             = ExerciseDataLoader()

        // When:  exercises(exerciseCategories:exerciseMethods:focusAreas:)
        let exercises = try loader.exercises(
            exerciseCategories: exerciseCategories,
            exerciseMethods: exerciseMethods,
            focusAreas: focusAreas
        )

        // Then:  id 개수와 중복을 뺀 개수가 같다
        let ids = exercises.map(\.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func id_1번_운동의_카테고리와_방식과_부위가_연결된다() throws {
        // Given: 앱 번들의 카테고리, 방식, 부위 목록
        let exerciseCategories = try ExerciseCategoryDataLoader().exerciseCategories()
        let exerciseMethods    = try ExerciseMethodDataLoader().exerciseMethods()
        let focusAreas         = try FocusAreaDataLoader().focusAreas()
        let loader             = ExerciseDataLoader()

        // When:  exercises(...)에서 id 1을 찾는다
        let exercises = try loader.exercises(
            exerciseCategories: exerciseCategories,
            exerciseMethods: exerciseMethods,
            focusAreas: focusAreas
        )
        let exercise = try #require(exercises.first { $0.id == 1 })

        // Then:  JSON의 code와 같은 카테고리, 방식, 부위가 연결되고 summary는 nil이다
        #expect(exercise.name == "견갑 서클")
        #expect(exercise.category.code == "WARMUP")
        #expect(exercise.method.code == "REPS")
        #expect(exercise.focusArea.code == "UPPER_PULL")
        #expect(exercise.summary == nil)
    }

    @Test func 카테고리_목록이_비어_있으면_exerciseCategoryNotFound를_던진다() throws {
        // Given: 카테고리 목록만 비어 있고 방식과 부위는 앱 번들의 목록
        let exerciseMethods = try ExerciseMethodDataLoader().exerciseMethods()
        let focusAreas      = try FocusAreaDataLoader().focusAreas()
        let loader          = ExerciseDataLoader()

        // When / Then: 첫 운동부터 카테고리를 찾지 못해 ExerciseDataError.exerciseCategoryNotFound
        #expect {
            try loader.exercises(
                exerciseCategories: [],
                exerciseMethods: exerciseMethods,
                focusAreas: focusAreas
            )
        } throws: { error in
            guard let exerciseError = error as? ExerciseDataError,
                  case .exerciseCategoryNotFound = exerciseError else {
                return false
            }
            return true
        }
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader      = ExerciseDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("Exercises.json")
        #expect(throws: ResourceDataError.fileNotFound("Exercises.json")) {
            try loader.exercises(
                exerciseCategories: [],
                exerciseMethods: [],
                focusAreas: []
            )
        }
    }
}
