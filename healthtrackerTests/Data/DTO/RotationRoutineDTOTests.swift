//
//  RotationRoutineDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("RotationRoutine DTO Unit Test")
struct RotationRoutineDTOTests {

    // MARK: - 변환

    @Test func 루틴_정보와_부위와_프로그램과_구간을_도메인으로_변환한다() throws {
        // Given: id 3, name "교정 A", focusAreaCode "GLUTE", trainingProgramCode "CORRECTION", 구간 1개를 가진 DTO
        let id                  = 3
        let name                = "교정 A"
        let focusAreaCode       = "GLUTE"
        let trainingProgramCode = "CORRECTION"
        let focusArea           = FocusArea(code: focusAreaCode, name: "둔근")
        let trainingProgram     = TrainingProgram(code: trainingProgramCode, name: "교정")
        let sectionKind         = SectionKind(code: "MAIN", name: "메인")
        let dto = RotationRoutineDTO(
            id: id,
            name: name,
            focusAreaCode: focusAreaCode,
            trainingProgramCode: trainingProgramCode,
            sections: [
                RotationSectionDTO(
                    id: 7,
                    name: "집중 교정",
                    sectionKindCode: "MAIN",
                    sectionExercises: [],
                    order: 1
                )
            ]
        )

        // When:  toDomain(focusAreas:trainingPrograms:sectionKinds:exercises:)
        let routine = try dto.toDomain(
            focusAreas: [focusArea],
            trainingPrograms: [trainingProgram],
            sectionKinds: [sectionKind],
            exercises: []
        )

        // Then:  값이 DTO와 같고, 부위와 프로그램이 연결된다
        #expect(routine.id == id)
        #expect(routine.name == name)
        #expect(routine.focus == focusArea)
        #expect(routine.program == trainingProgram)
        #expect(routine.sections.count == 1)
        #expect(routine.sections[0].id == 7)
    }

    @Test func 여러_부위_중_code가_같은_것을_연결한다() throws {
        // Given: ILIOPSOAS, GLUTE, LUMBAR_STABILITY 중 focusAreaCode가 "LUMBAR_STABILITY"인 DTO (첫 번째 항목이 아니다)
        let iliopsoas       = FocusArea(code: "ILIOPSOAS", name: "장요근")
        let glute           = FocusArea(code: "GLUTE", name: "둔근")
        let lumbarStability = FocusArea(code: "LUMBAR_STABILITY", name: "요추 안정화")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 C",
            focusAreaCode: "LUMBAR_STABILITY",
            trainingProgramCode: "CORRECTION",
            sections: []
        )

        // When:  toDomain(focusAreas:trainingPrograms:sectionKinds:exercises:)
        let routine = try dto.toDomain(
            focusAreas: [iliopsoas, glute, lumbarStability],
            trainingPrograms: [trainingProgram],
            sectionKinds: [],
            exercises: []
        )

        // Then:  code가 같은 LUMBAR_STABILITY가 연결된다
        #expect(routine.focus == lumbarStability)
    }

    @Test func 여러_프로그램_중_code가_같은_것을_연결한다() throws {
        // Given: CORRECTION, STRENGTH, MAINTENANCE 중 trainingProgramCode가 "MAINTENANCE"인 DTO (첫 번째 항목이 아니다)
        let focusArea   = FocusArea(code: "GLUTE", name: "둔근")
        let correction  = TrainingProgram(code: "CORRECTION", name: "교정")
        let strength    = TrainingProgram(code: "STRENGTH", name: "근력")
        let maintenance = TrainingProgram(code: "MAINTENANCE", name: "유지")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "유지 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "MAINTENANCE",
            sections: []
        )

        // When:  toDomain(focusAreas:trainingPrograms:sectionKinds:exercises:)
        let routine = try dto.toDomain(
            focusAreas: [focusArea],
            trainingPrograms: [correction, strength, maintenance],
            sectionKinds: [],
            exercises: []
        )

        // Then:  code가 같은 MAINTENANCE가 연결된다
        #expect(routine.program == maintenance)
    }

    @Test func 구간이_없는_루틴도_변환한다() throws {
        // Given: sections가 비어 있는 DTO
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "빈 루틴",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: []
        )

        // When:  toDomain(focusAreas:trainingPrograms:sectionKinds:exercises:)
        let routine = try dto.toDomain(
            focusAreas: [focusArea],
            trainingPrograms: [trainingProgram],
            sectionKinds: [],
            exercises: []
        )

        // Then:  sections가 비어 있다
        #expect(routine.sections.isEmpty)
    }

    @Test func 구간은_order_순서로_정렬한다() throws {
        // Given: 배열 순서가 order와 다른 구간 3개 (id 100: order 3, id 200: order 1, id 300: order 2)
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let sectionKind     = SectionKind(code: "MAIN", name: "메인")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: [
                RotationSectionDTO(
                    id: 100,
                    name: "마지막 구간",
                    sectionKindCode: "MAIN",
                    sectionExercises: [],
                    order: 3
                ),
                RotationSectionDTO(
                    id: 200,
                    name: "첫 구간",
                    sectionKindCode: "MAIN",
                    sectionExercises: [],
                    order: 1
                ),
                RotationSectionDTO(
                    id: 300,
                    name: "중간 구간",
                    sectionKindCode: "MAIN",
                    sectionExercises: [],
                    order: 2
                )
            ]
        )

        // When:  toDomain(focusAreas:trainingPrograms:sectionKinds:exercises:)
        let routine = try dto.toDomain(
            focusAreas: [focusArea],
            trainingPrograms: [trainingProgram],
            sectionKinds: [sectionKind],
            exercises: []
        )

        // Then:  order 1, 2, 3 순서(id 200, 300, 100)로 나온다
        #expect(routine.sections.map(\.id) == [200, 300, 100])
    }

    // MARK: - 에러

    @Test func 없는_focusAreaCode면_focusAreaNotFound를_던진다() {
        // Given: focusAreaCode "UNKNOWN"인 DTO와 GLUTE만 있는 부위 목록
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "UNKNOWN",
            trainingProgramCode: "CORRECTION",
            sections: []
        )

        // When / Then: RotationRoutineDataError.focusAreaNotFound
        #expect {
            try dto.toDomain(
                focusAreas: [focusArea],
                trainingPrograms: [trainingProgram],
                sectionKinds: [],
                exercises: []
            )
        } throws: { error in
            isFocusAreaNotFound(error)
        }
    }

    @Test func 부위_목록이_비어_있으면_focusAreaNotFound를_던진다() {
        // Given: 부위 목록이 비어 있다
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: []
        )

        // When / Then: RotationRoutineDataError.focusAreaNotFound
        #expect {
            try dto.toDomain(
                focusAreas: [],
                trainingPrograms: [trainingProgram],
                sectionKinds: [],
                exercises: []
            )
        } throws: { error in
            isFocusAreaNotFound(error)
        }
    }

    @Test func 없는_trainingProgramCode면_trainingProgramNotFound를_던진다() {
        // Given: trainingProgramCode "UNKNOWN"인 DTO와 CORRECTION만 있는 프로그램 목록
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "UNKNOWN",
            sections: []
        )

        // When / Then: RotationRoutineDataError.trainingProgramNotFound
        #expect {
            try dto.toDomain(
                focusAreas: [focusArea],
                trainingPrograms: [trainingProgram],
                sectionKinds: [],
                exercises: []
            )
        } throws: { error in
            isTrainingProgramNotFound(error)
        }
    }

    @Test func 프로그램_목록이_비어_있으면_trainingProgramNotFound를_던진다() {
        // Given: 프로그램 목록이 비어 있다
        let focusArea = FocusArea(code: "GLUTE", name: "둔근")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: []
        )

        // When / Then: RotationRoutineDataError.trainingProgramNotFound
        #expect {
            try dto.toDomain(
                focusAreas: [focusArea],
                trainingPrograms: [],
                sectionKinds: [],
                exercises: []
            )
        } throws: { error in
            isTrainingProgramNotFound(error)
        }
    }

    @Test func 없는_sectionKindCode가_있으면_sectionKindNotFound를_전파한다() {
        // Given: 구간 종류 목록에 없는 sectionKindCode "UNKNOWN"을 가진 구간
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let sectionKind     = SectionKind(code: "MAIN", name: "메인")
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: [
                RotationSectionDTO(
                    id: 7,
                    name: "집중 교정",
                    sectionKindCode: "UNKNOWN",
                    sectionExercises: [],
                    order: 1
                )
            ]
        )

        // When / Then: 하위 DTO의 RotationSectionDataError.sectionKindNotFound가 그대로 올라온다
        #expect {
            try dto.toDomain(
                focusAreas: [focusArea],
                trainingPrograms: [trainingProgram],
                sectionKinds: [sectionKind],
                exercises: []
            )
        } throws: { error in
            isSectionKindNotFound(error)
        }
    }

    @Test func 없는_exerciseId가_있으면_exerciseNotFound를_전파한다() {
        // Given: 운동 목록에 없는 exerciseId 999를 가진 구간 운동이 들어 있는 구간
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let sectionKind     = SectionKind(code: "MAIN", name: "메인")
        let sectionExercise = SectionExerciseDTO(
            id: 1,
            exerciseId: 999,
            recommendedSetsMinimum: 2,
            recommendedSetsMaximum: 2,
            recommendedRepsMinimum: 10,
            recommendedRepsMaximum: 10,
            recommendedWeightMinimum: nil,
            recommendedWeightMaximum: nil,
            recommendedSecondsMinimum: nil,
            recommendedSecondsMaximum: nil,
            recommendedRpeMinimum: nil,
            recommendedRpeMaximum: nil,
            recommendedTools: nil,
            order: 1
        )
        let dto = RotationRoutineDTO(
            id: 1,
            name: "교정 A",
            focusAreaCode: "GLUTE",
            trainingProgramCode: "CORRECTION",
            sections: [
                RotationSectionDTO(
                    id: 7,
                    name: "집중 교정",
                    sectionKindCode: "MAIN",
                    sectionExercises: [sectionExercise],
                    order: 1
                )
            ]
        )

        // When / Then: 하위의 하위 DTO의 SectionExerciseDataError.exerciseNotFound가 그대로 올라온다
        #expect {
            try dto.toDomain(
                focusAreas: [focusArea],
                trainingPrograms: [trainingProgram],
                sectionKinds: [sectionKind],
                exercises: []
            )
        } throws: { error in
            isExerciseNotFound(error)
        }
    }

    // MARK: - JSON 디코딩

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: 모든 키를 가진 JSON 한 건(구간 1개)과 부위, 프로그램, 구간 종류
        let id              = 3
        let name            = "교정 A"
        let focusArea       = FocusArea(code: "GLUTE", name: "둔근")
        let trainingProgram = TrainingProgram(code: "CORRECTION", name: "교정")
        let sectionKind     = SectionKind(code: "MAIN", name: "메인")
        let json = """
            {
                "id": \(id),
                "name": "\(name)",
                "focusAreaCode": "\(focusArea.code)",
                "trainingProgramCode": "\(trainingProgram.code)",
                "sections": [
                    {
                        "id": 7,
                        "name": "집중 교정",
                        "sectionKindCode": "\(sectionKind.code)",
                        "order": 1,
                        "sectionExercises": []
                    }
                ]
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let dto = try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        let routine = try dto.toDomain(
            focusAreas: [focusArea],
            trainingPrograms: [trainingProgram],
            sectionKinds: [sectionKind],
            exercises: []
        )

        // Then:  값이 JSON과 같다
        #expect(routine.id == id)
        #expect(routine.name == name)
        #expect(routine.focus == focusArea)
        #expect(routine.program == trainingProgram)
        #expect(routine.sections.count == 1)
        #expect(routine.sections[0].sectionKind == sectionKind)
    }

    @Test func sections가_빈_배열인_JSON도_디코딩한다() throws {
        // Given: sections가 빈 배열인 JSON
        let json = """
            { "id": 1, "name": "빈 루틴", "focusAreaCode": "GLUTE", "trainingProgramCode": "CORRECTION", "sections": [] }
        """

        // When:  디코딩
        let dto = try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))

        // Then:  sections가 비어 있다
        #expect(dto.sections.isEmpty)
    }

    @Test func id가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: id가 빠진 JSON
        let json = """
            { "name": "교정 A", "focusAreaCode": "GLUTE", "trainingProgramCode": "CORRECTION", "sections": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let json = """
            { "id": 1, "focusAreaCode": "GLUTE", "trainingProgramCode": "CORRECTION", "sections": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    @Test func focusAreaCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: focusAreaCode가 빠진 JSON
        let json = """
            { "id": 1, "name": "교정 A", "trainingProgramCode": "CORRECTION", "sections": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    @Test func trainingProgramCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: trainingProgramCode가 빠진 JSON
        let json = """
            { "id": 1, "name": "교정 A", "focusAreaCode": "GLUTE", "sections": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    @Test func sections가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: sections가 빠진 JSON
        let json = """
            { "id": 1, "name": "교정 A", "focusAreaCode": "GLUTE", "trainingProgramCode": "CORRECTION" }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_객체_JSON이면_디코딩_에러를_던진다() {
        // Given: 키가 하나도 없는 빈 객체 JSON
        let json = "{}"

        // When / Then: 필수 키가 모두 없으므로 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationRoutineDTO.self, from: Data(json.utf8))
        }
    }

    // MARK: - 도우미

    private func isFocusAreaNotFound(_ error: any Error) -> Bool {
        guard let routineError = error as? RotationRoutineDataError,
              case .focusAreaNotFound = routineError else {
            return false
        }
        return true
    }

    private func isTrainingProgramNotFound(_ error: any Error) -> Bool {
        guard let routineError = error as? RotationRoutineDataError,
              case .trainingProgramNotFound = routineError else {
            return false
        }
        return true
    }

    private func isSectionKindNotFound(_ error: any Error) -> Bool {
        guard let sectionError = error as? RotationSectionDataError,
              case .sectionKindNotFound = sectionError else {
            return false
        }
        return true
    }

    private func isExerciseNotFound(_ error: any Error) -> Bool {
        guard let sectionExerciseError = error as? SectionExerciseDataError,
              case .exerciseNotFound = sectionExerciseError else {
            return false
        }
        return true
    }
}
