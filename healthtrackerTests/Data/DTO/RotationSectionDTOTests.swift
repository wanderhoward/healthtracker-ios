//
//  RotationSectionDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("RotationSection DTO Unit Test")
struct RotationSectionDTOTests {

    // MARK: - 변환

    @Test func 구간_정보와_구간_종류와_운동을_도메인으로_변환한다() throws {
        // Given: id 7, name "집중 교정", sectionKindCode "MAIN", order 2, 운동 1개를 가진 DTO
        let id              = 7
        let name            = "집중 교정"
        let sectionKindCode = "MAIN"
        let order           = 2
        let sectionKind     = SectionKind(code: sectionKindCode, name: "메인")
        let method          = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise = Exercise.make(id: 34, method: method)
        let dto = RotationSectionDTO(
            id: id,
            name: name,
            sectionKindCode: sectionKindCode,
            sectionExercises: [makeSectionExerciseDTO(id: 1, exerciseId: 34, order: 1)],
            order: order,
        )

        // When:  toDomain(sectionKinds:exercises:)
        let section = try dto.toDomain(sectionKinds: [sectionKind], exercises: [exercise])

        // Then:  값이 DTO와 같고, 구간 종류와 운동이 연결된다
        #expect(section.id == id)
        #expect(section.name == name)
        #expect(section.order == order)
        #expect(section.sectionKind == sectionKind)
        #expect(section.sectionExercises.count == 1)
        #expect(section.sectionExercises[0].exercise == exercise)
    }

    @Test func 여러_구간_종류_중_code가_같은_것을_연결한다() throws {
        // Given: WARMUP, MAIN, COOLDOWN 중 sectionKindCode가 "COOLDOWN"인 DTO (첫 번째 항목이 아니다)
        let warmup   = SectionKind(code: "WARMUP", name: "워밍업")
        let main     = SectionKind(code: "MAIN", name: "메인")
        let cooldown = SectionKind(code: "COOLDOWN", name: "마무리")
        let dto = RotationSectionDTO(
            id: 1,
            name: "마무리 스트레칭",
            sectionKindCode: "COOLDOWN",
            sectionExercises: [],
            order: 3,
        )

        // When:  toDomain(sectionKinds:exercises:)
        let section = try dto.toDomain(
            sectionKinds: [warmup, main, cooldown],
            exercises: []
        )

        // Then:  code가 같은 COOLDOWN이 연결된다
        #expect(section.sectionKind == cooldown)
    }

    @Test func 운동이_없는_구간도_변환한다() throws {
        // Given: 운동 배열이 비어 있는 DTO
        let kind = SectionKind(code: "MAIN", name: "메인")
        let dto = RotationSectionDTO(
            id: 1,
            name: "빈 구간",
            sectionKindCode: "MAIN",
            sectionExercises: [],
            order: 1,
        )

        // When:  toDomain(sectionKinds:exercises:)
        let section = try dto.toDomain(
            sectionKinds: [kind],
            exercises: []
        )

        // Then:  sectionExercises가 비어 있다
        #expect(section.sectionExercises.isEmpty)
    }

    @Test func 운동은_order_순서로_정렬한다() throws {
        // Given: JSON 배열 순서가 order와 다른 운동 3개 (id 10: order 3, id 11: order 1, id 12: order 2)
        let kind   = SectionKind(code: "MAIN", name: "메인")
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise = Exercise.make(id: 34, method: method)
        let dto = RotationSectionDTO(
            id: 1,
            name: "집중 교정",
            sectionKindCode: "MAIN",
            sectionExercises: [
                makeSectionExerciseDTO(id: 10, exerciseId: 34, order: 3),
                makeSectionExerciseDTO(id: 11, exerciseId: 34, order: 1),
                makeSectionExerciseDTO(id: 12, exerciseId: 34, order: 2)
            ],
            order: 1,
        )

        // When:  toDomain(sectionKinds:exercises:)
        let section = try dto.toDomain(
            sectionKinds: [kind],
            exercises: [exercise]
        )

        // Then:  order 1, 2, 3 순서(id 11, 12, 10)로 나온다
        #expect(section.sectionExercises.map(\.id) == [11, 12, 10])
    }

    // MARK: - 에러

    @Test func 없는_sectionKindCode면_sectionKindNotFound를_던진다() {
        // Given: sectionKindCode "UNKNOWN"인 DTO와 WARMUP만 있는 구간 종류 목록
        let kinds = [SectionKind(code: "WARMUP", name: "워밍업")]
        let dto = RotationSectionDTO(
            id: 1,
            name: "집중 교정",
            sectionKindCode: "UNKNOWN",
            sectionExercises: [],
            order: 1,
        )

        // When / Then: RotationSectionDataError.sectionKindNotFound
        #expect {
            try dto.toDomain(
                sectionKinds: kinds,
                exercises: []
            )
        } throws: { error in
            isSectionKindNotFound(error)
        }
    }

    @Test func 구간_종류_목록이_비어_있으면_sectionKindNotFound를_던진다() {
        // Given: 구간 종류 목록이 비어 있다
        let dto = RotationSectionDTO(
            id: 1,
            name: "집중 교정",
            sectionKindCode: "MAIN",
            sectionExercises: [],
            order: 1,
        )

        // When / Then: RotationSectionDataError.sectionKindNotFound
        #expect {
            try dto.toDomain(
                sectionKinds: [],
                exercises: []
            )
        } throws: { error in
            isSectionKindNotFound(error)
        }
    }

    @Test func 없는_exerciseId가_있으면_exerciseNotFound를_전파한다() {
        // Given: 운동 목록에 없는 exerciseId 999를 가진 구간 운동
        let kind   = SectionKind(code: "MAIN", name: "메인")
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise = Exercise.make(id: 34, method: method)
        let dto = RotationSectionDTO(
            id: 1,
            name: "집중 교정",
            sectionKindCode: "MAIN",
            sectionExercises: [makeSectionExerciseDTO(id: 1, exerciseId: 999, order: 1)],
            order: 1,
        )

        // When / Then: 하위 DTO의 SectionExerciseDataError.exerciseNotFound가 그대로 올라온다
        #expect {
            try dto.toDomain(
                sectionKinds: [kind],
                exercises: [exercise]
            )
        } throws: { error in
            isExerciseNotFound(error)
        }
    }

    @Test func 방식이_쓰는_값이_없는_구간_운동이_있으면_methodMismatch를_전파한다() {
        // Given: REPS 방식(세트와 횟수를 씀) 운동인데 값이 하나도 없는 구간 운동
        let kind   = SectionKind(code: "MAIN", name: "메인")
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise = Exercise.make(id: 34, method: method)
        let emptyValueExercise = SectionExerciseDTO(
            id: 1,
            exerciseId: 34,
            recommendedSetsMinimum: nil,
            recommendedSetsMaximum: nil,
            recommendedRepsMinimum: nil,
            recommendedRepsMaximum: nil,
            recommendedWeightMinimum: nil,
            recommendedWeightMaximum: nil,
            recommendedSecondsMinimum: nil,
            recommendedSecondsMaximum: nil,
            recommendedRpeMinimum: nil,
            recommendedRpeMaximum: nil,
            recommendedTools: nil,
            order: 1
        )
        let dto = RotationSectionDTO(
            id: 1,
            name: "집중 교정",
            sectionKindCode: "MAIN",
            sectionExercises: [emptyValueExercise],
            order: 1,
        )

        // When / Then: 하위 DTO의 SectionExerciseDataError.methodMismatch가 그대로 올라온다
        #expect {
            try dto.toDomain(
                sectionKinds: [kind],
                exercises: [exercise]
            )
        } throws: { error in
            isMethodMismatch(error)
        }
    }

    // MARK: - JSON 디코딩

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: 모든 키를 가진 JSON 한 건과 MAIN 구간 종류, REPS 방식 운동
        let id              = 7
        let name            = "집중 교정"
        let sectionKindCode = "MAIN"
        let order           = 2
        let kind            = SectionKind(code: sectionKindCode, name: "메인")
        let method          = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise = Exercise.make(id: 34, method: method)
        let json = """
            {
                "id": \(id),
                "name": "\(name)",
                "sectionKindCode": "\(sectionKindCode)",
                "order": \(order),
                "sectionExercises": [
                    {
                        "id": 1,
                        "exerciseId": 34,
                        "recommendedSetsMinimum": 2,
                        "recommendedSetsMaximum": 3,
                        "recommendedRepsMinimum": 10,
                        "recommendedRepsMaximum": 12,
                        "order": 1
                    }
                ]
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let dto = try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        let section = try dto.toDomain(
            sectionKinds: [kind],
            exercises: [exercise]
        )

        // Then:  값이 JSON과 같다
        #expect(section.id == id)
        #expect(section.name == name)
        #expect(section.order == order)
        #expect(section.sectionKind == kind)
        #expect(section.sectionExercises.count == 1)
        #expect(section.sectionExercises[0].recommendedSets == 2...3)
        #expect(section.sectionExercises[0].recommendedReps == 10...12)
    }

    @Test func sectionExercises가_빈_배열인_JSON도_디코딩한다() throws {
        // Given: sectionExercises가 빈 배열인 JSON
        let json = """
            { "id": 1, "name": "빈 구간", "sectionKindCode": "MAIN", "order": 1, "sectionExercises": [] }
        """

        // When:  디코딩
        let dto = try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))

        // Then:  sectionExercises가 비어 있다
        #expect(dto.sectionExercises.isEmpty)
    }

    @Test func id가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: id가 빠진 JSON
        let json = """
            { "name": "집중 교정", "sectionKindCode": "MAIN", "order": 1, "sectionExercises": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let json = """
            { "id": 1, "sectionKindCode": "MAIN", "order": 1, "sectionExercises": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    @Test func sectionKindCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: sectionKindCode가 빠진 JSON
        let json = """
            { "id": 1, "name": "집중 교정", "order": 1, "sectionExercises": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    @Test func order가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: order가 빠진 JSON
        let json = """
            { "id": 1, "name": "집중 교정", "sectionKindCode": "MAIN", "sectionExercises": [] }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    @Test func sectionExercises가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: sectionExercises가 빠진 JSON
        let json = """
            { "id": 1, "name": "집중 교정", "sectionKindCode": "MAIN", "order": 1 }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_객체_JSON이면_디코딩_에러를_던진다() {
        // Given: 키가 하나도 없는 빈 객체 JSON
        let json = "{}"

        // When / Then: 필수 키가 모두 없으므로 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RotationSectionDTO.self, from: Data(json.utf8))
        }
    }

    // MARK: - 도우미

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

    private func isMethodMismatch(_ error: any Error) -> Bool {
        guard let sectionExerciseError = error as? SectionExerciseDataError,
              case .methodMismatch = sectionExerciseError else {
            return false
        }
        return true
    }
}

/// REPS 방식(세트와 횟수를 씀)에 맞는 구간 운동 DTO를 만든다. sets 2~2, reps 10~10.
private func makeSectionExerciseDTO(
    id: Int,
    exerciseId: Int,
    order: Int
) -> SectionExerciseDTO {
    SectionExerciseDTO(
        id: id,
        exerciseId: exerciseId,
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
        order: order
    )
}
