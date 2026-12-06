//
//  RotationRoutineDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("RotationRoutine DataLoader Integration Test")
struct RotationRoutineDataLoaderTests {

    @Test func 번들의_RotationRoutines_json을_3개_읽는다() throws {
        // Given: 앱 번들의 부위, 프로그램, 구간 종류, 운동 목록
        let rotationRoutines = try loadRotationRoutines()

        // Then:  교정 A, B, C 3개를 읽는다. 연결에 실패한 항목이 있으면 에러가 나므로 여기까지 오지 못한다
        #expect(rotationRoutines.count == 3)
        #expect(rotationRoutines.map(\.focus.code) == ["ILIOPSOAS", "GLUTE", "LUMBAR_STABILITY"])
    }

    @Test func 모든_루틴의_프로그램은_CORRECTION이다() throws {
        // Given: 앱 번들에서 읽은 루틴
        let rotationRoutines = try loadRotationRoutines()

        // Then:  3개 모두 CORRECTION이다
        #expect(rotationRoutines.allSatisfy { $0.program.code == "CORRECTION" })
    }

    @Test func 모든_루틴은_구간_7개를_order_순서로_가진다() throws {
        // Given: 앱 번들에서 읽은 루틴
        let rotationRoutines = try loadRotationRoutines()

        // Then:  루틴마다 구간 order가 1부터 7까지 순서대로이다
        for rotationRoutine in rotationRoutines {
            #expect(rotationRoutine.sections.map(\.order) == [1, 2, 3, 4, 5, 6, 7])
        }
    }

    @Test func 교정_A의_구간_종류와_구간별_운동_개수가_JSON과_같다() throws {
        // Given: 앱 번들에서 읽은 루틴에서 교정 A(id 1)를 찾는다
        let rotationRoutines = try loadRotationRoutines()
        let routineA = try #require(rotationRoutines.first { $0.id == 1 })

        // Then:  구간 종류와 구간별 운동 개수가 JSON과 같다
        let kindCodes      = routineA.sections.map(\.sectionKind.code)
        let exerciseCounts = routineA.sections.map(\.sectionExercises.count)
        #expect(kindCodes == ["HABIT", "WARMUP", "MAIN", "MAIN", "MAIN", "CARDIO", "COOLDOWN"])
        #expect(exerciseCounts == [1, 5, 5, 6, 4, 2, 2])
    }

    @Test func 구간_운동은_전체_74개이고_id는_중복되지_않는다() throws {
        // Given: 앱 번들에서 읽은 루틴
        let rotationRoutines = try loadRotationRoutines()

        // Then:  3개 루틴의 구간 운동은 모두 74개이고 id가 겹치지 않는다
        let sectionExerciseIds = rotationRoutines
            .flatMap(\.sections)
            .flatMap(\.sectionExercises)
            .map(\.id)
        #expect(sectionExerciseIds.count == 74)
        #expect(Set(sectionExerciseIds).count == 74)
    }

    @Test func 부위_목록이_비어_있으면_focusAreaNotFound를_던진다() throws {
        // Given: 부위 목록만 비어 있고 나머지는 앱 번들의 목록
        let trainingPrograms = try TrainingProgramDataLoader().trainingPrograms()
        let sectionKinds     = try SectionKindDataLoader().sectionKinds()
        let exercises        = try loadExercises()
        let loader           = RotationRoutineDataLoader()

        // When / Then: 첫 루틴부터 부위를 찾지 못해 RotationRoutineDataError.focusAreaNotFound
        #expect {
            try loader.rotationRoutines(
                focusAreas: [],
                trainingPrograms: trainingPrograms,
                sectionKinds: sectionKinds,
                exercises: exercises
            )
        } throws: { error in
            guard let routineError = error as? RotationRoutineDataError,
                  case .focusAreaNotFound = routineError else {
                return false
            }
            return true
        }
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader      = RotationRoutineDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("RotationRoutines.json")
        #expect(throws: ResourceDataError.fileNotFound("RotationRoutines.json")) {
            try loader.rotationRoutines(
                focusAreas: [],
                trainingPrograms: [],
                sectionKinds: [],
                exercises: []
            )
        }
    }

    // MARK: - 도우미

    private func loadExercises() throws -> [Exercise] {
        try ExerciseDataLoader().exercises(
            exerciseCategories: try ExerciseCategoryDataLoader().exerciseCategories(),
            exerciseMethods: try ExerciseMethodDataLoader().exerciseMethods(),
            focusAreas: try FocusAreaDataLoader().focusAreas()
        )
    }

    private func loadRotationRoutines() throws -> [RotationRoutine] {
        try RotationRoutineDataLoader().rotationRoutines(
            focusAreas: try FocusAreaDataLoader().focusAreas(),
            trainingPrograms: try TrainingProgramDataLoader().trainingPrograms(),
            sectionKinds: try SectionKindDataLoader().sectionKinds(),
            exercises: try loadExercises()
        )
    }
}
