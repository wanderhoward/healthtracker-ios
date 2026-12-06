//
//  SectionExerciseDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("SectionExercise DTO Unit Test")
struct SectionExerciseDTOTests {
    // MARK: - 변환

    @Test func 최소와_최대가_있으면_ClosedRange로_변환한다() throws {
        // Given: REPS 방식 운동과 sets 2~3, reps 10~12, weight 20.0~25.0 권장 값
        let exerciseId    = 34
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise      = Exercise.make(id: exerciseId, method: method)
        let setsMinimum   = 2
        let setsMaximum   = 3
        let repsMinimum   = 10
        let repsMaximum   = 12
        let weightMinimum = 20.0
        let weightMaximum = 25.0
        let dto = makeDTO(
            exerciseId: exerciseId,
            recommendedSetsMinimum: setsMinimum,
            recommendedSetsMaximum: setsMaximum,
            recommendedRepsMinimum: repsMinimum,
            recommendedRepsMaximum: repsMaximum,
            recommendedWeightMinimum: weightMinimum,
            recommendedWeightMaximum: weightMaximum
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  각 권장 값이 ClosedRange이고, 쓰지 않는 값(seconds, rpe)은 nil이다
        #expect(sectionExercise.exercise == exercise)
        #expect(sectionExercise.recommendedSets == setsMinimum...setsMaximum)
        #expect(sectionExercise.recommendedReps == repsMinimum...repsMaximum)
        #expect(sectionExercise.recommendedWeight == weightMinimum...weightMaximum)
        #expect(sectionExercise.recommendedSeconds == nil)
        #expect(sectionExercise.recommendedRpe == nil)
    }

    @Test func 최소와_최대가_같으면_한_값짜리_범위가_된다() throws {
        // Given: REPS 방식 운동과 sets 2~2, reps 12~12
        let exerciseId = 34
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise   = Exercise.make(id: exerciseId, method: method)
        let sets       = 2
        let reps       = 12
        let dto = makeDTO(
            exerciseId: exerciseId,
            recommendedSetsMinimum: sets,
            recommendedSetsMaximum: sets,
            recommendedRepsMinimum: reps,
            recommendedRepsMaximum: reps
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  한 값짜리 범위이다
        #expect(sectionExercise.recommendedSets == sets...sets)
        #expect(sectionExercise.recommendedReps == reps...reps)
    }

    @Test func 무게_값이_없으면_recommendedWeight를_nil로_변환한다() throws {
        // Given: REPS 방식(무게 사용)인데 weight 최소/최대가 모두 없는 DTO
        let exerciseId = 34
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise   = Exercise.make(id: exerciseId, method: method)
        let dto = makeDTO(
            exerciseId: exerciseId,
            recommendedSetsMinimum: 2,
            recommendedSetsMaximum: 2,
            recommendedRepsMinimum: 10,
            recommendedRepsMaximum: 10
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  recommendedWeight가 nil이다
        #expect(sectionExercise.recommendedWeight == nil)
    }

    @Test func 시간_유지형_방식은_세트와_시간을_변환한다() throws {
        // Given: HOLD 방식 운동과 sets 2~2, seconds 30~45
        let exerciseId     = 34
        let method = ExerciseMethod(
            code: "HOLD",
            name: "시간 유지형",
            usesSets: true,
            usesReps: false,
            usesSeconds: true,
            usesWeight: true,
            usesRpe: false
        )
        let exercise       = Exercise.make(id: exerciseId, method: method)
        let setsMinimum    = 2
        let setsMaximum    = 2
        let secondsMinimum = 30
        let secondsMaximum = 45
        let dto = makeDTO(
            exerciseId: exerciseId,
            recommendedSetsMinimum: setsMinimum,
            recommendedSetsMaximum: setsMaximum,
            recommendedSecondsMinimum: secondsMinimum,
            recommendedSecondsMaximum: secondsMaximum
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  sets, seconds가 범위이고 reps는 nil이다
        #expect(sectionExercise.recommendedSets == setsMinimum...setsMaximum)
        #expect(sectionExercise.recommendedSeconds == secondsMinimum...secondsMaximum)
        #expect(sectionExercise.recommendedReps == nil)
    }

    @Test func 유산소_방식은_시간과_강도를_변환한다() throws {
        // Given: CARDIO 방식 운동과 seconds 1200~1200, rpe 5~6 (세트와 횟수 없음)
        let exerciseId     = 34
        let method = ExerciseMethod(
            code: "CARDIO",
            name: "지속 시간+강도형",
            usesSets: false,
            usesReps: false,
            usesSeconds: true,
            usesWeight: false,
            usesRpe: true
        )
        let exercise       = Exercise.make(id: exerciseId, method: method)
        let seconds        = 1200
        let rpeMinimum     = 5
        let rpeMaximum     = 6
        let dto = makeDTO(
            exerciseId: exerciseId,
            recommendedSecondsMinimum: seconds,
            recommendedSecondsMaximum: seconds,
            recommendedRpeMinimum: rpeMinimum,
            recommendedRpeMaximum: rpeMaximum
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  seconds, rpe가 범위이고 sets, reps, weight는 nil이다
        #expect(sectionExercise.recommendedSeconds == seconds...seconds)
        #expect(sectionExercise.recommendedRpe == rpeMinimum...rpeMaximum)
        #expect(sectionExercise.recommendedSets == nil)
        #expect(sectionExercise.recommendedReps == nil)
        #expect(sectionExercise.recommendedWeight == nil)
    }

    @Test func id와_order와_recommendedTools를_그대로_옮긴다() throws {
        // Given: id 7, order 3, 도구 ["초록색 밴드", "맨몸"]인 DTO
        let id               = 7
        let order            = 3
        let recommendedTools = ["초록색 밴드", "맨몸"]
        let exerciseId       = 34
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise         = Exercise.make(id: exerciseId, method: method)
        let dto = makeDTO(
            id: id,
            exerciseId: exerciseId,
            recommendedSetsMinimum: 2,
            recommendedSetsMaximum: 2,
            recommendedRepsMinimum: 10,
            recommendedRepsMaximum: 10,
            recommendedTools: recommendedTools,
            order: order
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  값이 그대로이다
        #expect(sectionExercise.id == id)
        #expect(sectionExercise.order == order)
        #expect(sectionExercise.recommendedTools == recommendedTools)
    }

    // MARK: - 운동 찾기

    @Test func 없는_exerciseId면_exerciseNotFound를_던진다() {
        // Given: 목록에 없는 exerciseId를 가진 DTO
        let exercises = [Exercise.make(id: 1)]
        let dto = makeDTO(exerciseId: 99)

        // When / Then: SectionExerciseDataError.exerciseNotFound
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            guard let sectionExerciseError = error as? SectionExerciseDataError,
                  case .exerciseNotFound = sectionExerciseError else {
                return false
            }
            return true
        }
    }

    // MARK: - 범위 검증

    enum RangeField: CaseIterable, Sendable {
        case sets, reps, weight, seconds, rpe

        func dto(minimum: Int?, maximum: Int?) -> SectionExerciseDTO {
            switch self {
            case .sets:
                return makeDTO(
                    recommendedSetsMinimum: minimum,
                    recommendedSetsMaximum: maximum
                )
            case .reps:
                return makeDTO(
                    recommendedRepsMinimum: minimum,
                    recommendedRepsMaximum: maximum
                )
            case .weight:
                return makeDTO(
                    recommendedWeightMinimum: minimum.map(Double.init),
                    recommendedWeightMaximum: maximum.map(Double.init)
                )
            case .seconds:
                return makeDTO(
                    recommendedSecondsMinimum: minimum,
                    recommendedSecondsMaximum: maximum
                )
            case .rpe:
                return makeDTO(
                    recommendedRpeMinimum: minimum,
                    recommendedRpeMaximum: maximum
                )
            }
        }
    }

    @Test(arguments: RangeField.allCases)
    func 최소만_있고_최대가_없으면_invalidRange를_던진다(field: RangeField) {
        // Given: 모든 값을 쓰는 방식의 운동과, 최소만 있는 DTO
        let method = ExerciseMethod(
            code: "ALL",
            name: "전부 사용",
            usesSets: true,
            usesReps: true,
            usesSeconds: true,
            usesWeight: true,
            usesRpe: true
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = field.dto(minimum: 1, maximum: nil)

        // When / Then: SectionExerciseDataError.invalidRange
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            isInvalidRange(error)
        }
    }

    @Test(arguments: RangeField.allCases)
    func 최대만_있고_최소가_없으면_invalidRange를_던진다(field: RangeField) {
        // Given: 모든 값을 쓰는 방식의 운동과, 최대만 있는 DTO
        let method = ExerciseMethod(
            code: "ALL",
            name: "전부 사용",
            usesSets: true,
            usesReps: true,
            usesSeconds: true,
            usesWeight: true,
            usesRpe: true
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = field.dto(minimum: nil, maximum: 3)

        // When / Then: SectionExerciseDataError.invalidRange
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            isInvalidRange(error)
        }
    }

    @Test(arguments: RangeField.allCases)
    func 최소가_최대보다_크면_invalidRange를_던진다(field: RangeField) {
        // Given: 모든 값을 쓰는 방식의 운동과, 최소 5 > 최대 3인 DTO
        let method = ExerciseMethod(
            code: "ALL",
            name: "전부 사용",
            usesSets: true,
            usesReps: true,
            usesSeconds: true,
            usesWeight: true,
            usesRpe: true
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = field.dto(minimum: 5, maximum: 3)

        // When / Then: SectionExerciseDataError.invalidRange (범위 생성 전에 검증해서 죽지 않는다)
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            isInvalidRange(error)
        }
    }

    // MARK: - 방식 플래그 검증

    @Test func 방식이_쓰지_않는_값이_있어도_에러없이_변환한다() throws {
        // Given: HOLD 방식(횟수를 쓰지 않음)인데 reps가 있는 DTO
        let method = ExerciseMethod(
            code: "HOLD",
            name: "시간 유지형",
            usesSets: true,
            usesReps: false,
            usesSeconds: true,
            usesWeight: true,
            usesRpe: false
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = makeDTO(
            recommendedSetsMinimum: 2,
            recommendedSetsMaximum: 2,
            recommendedRepsMinimum: 10,
            recommendedRepsMaximum: 10,
            recommendedSecondsMinimum: 30,
            recommendedSecondsMaximum: 30
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: exercises)

        // Then:  에러 없이 변환되고 쓰는 값(seconds)은 그대로다
        #expect(sectionExercise.recommendedSeconds == 30...30)
    }

    @Test func 유산소_방식에_무게가_있어도_에러없이_변환한다() throws {
        // Given: CARDIO 방식(무게를 쓰지 않음)인데 weight가 있는 DTO
        let method = ExerciseMethod(
            code: "CARDIO",
            name: "지속 시간+강도형",
            usesSets: false,
            usesReps: false,
            usesSeconds: true,
            usesWeight: false,
            usesRpe: true
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = makeDTO(
            recommendedWeightMinimum: 10.0,
            recommendedWeightMaximum: 10.0,
            recommendedSecondsMinimum: 1200,
            recommendedSecondsMaximum: 1200,
            recommendedRpeMinimum: 5,
            recommendedRpeMaximum: 5
        )

        // When:  toDomain(exercises:)
        let sectionExercise = try dto.toDomain(exercises: exercises)

        // Then:  에러 없이 변환되고 쓰는 값(seconds, rpe)은 그대로다
        #expect(sectionExercise.recommendedSeconds == 1200...1200)
        #expect(sectionExercise.recommendedRpe == 5...5)
    }

    @Test func 방식이_쓰는_값이_없으면_methodMismatch를_던진다() {
        // Given: REPS 방식(세트와 횟수를 씀)인데 reps가 없는 DTO
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = makeDTO(
            recommendedSetsMinimum: 2,
            recommendedSetsMaximum: 2
        )

        // When / Then: SectionExerciseDataError.methodMismatch
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            isMethodMismatch(error)
        }
    }

    @Test func 유산소_방식에_강도가_없으면_methodMismatch를_던진다() {
        // Given: CARDIO 방식(시간과 강도를 씀)인데 rpe가 없는 DTO
        let method = ExerciseMethod(
            code: "CARDIO",
            name: "지속 시간+강도형",
            usesSets: false,
            usesReps: false,
            usesSeconds: true,
            usesWeight: false,
            usesRpe: true
        )
        let exercises = [Exercise.make(id: 1, method: method)]
        let dto = makeDTO(
            recommendedSecondsMinimum: 1200,
            recommendedSecondsMaximum: 1200
        )

        // When / Then: SectionExerciseDataError.methodMismatch
        #expect {
            try dto.toDomain(exercises: exercises)
        } throws: { error in
            isMethodMismatch(error)
        }
    }

    // MARK: - JSON 디코딩

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: 모든 키를 가진 JSON 한 건과 REPS 방식 운동
        let id         = 7
        let exerciseId = 34
        let order      = 2
        let method = ExerciseMethod(
            code: "REPS",
            name: "횟수형",
            usesSets: true,
            usesReps: true,
            usesSeconds: false,
            usesWeight: true,
            usesRpe: false
        )
        let exercise   = Exercise.make(id: exerciseId, method: method)
        let json = """
            {
                "id": \(id),
                "exerciseId": \(exerciseId),
                "recommendedSetsMinimum": 2,
                "recommendedSetsMaximum": 3,
                "recommendedRepsMinimum": 10,
                "recommendedRepsMaximum": 12,
                "recommendedWeightMinimum": 17.5,
                "recommendedWeightMaximum": 20.0,
                "recommendedTools": ["덤벨"],
                "order": \(order)
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let dto             = try JSONDecoder().decode(SectionExerciseDTO.self, from: Data(json.utf8))
        let sectionExercise = try dto.toDomain(exercises: [exercise])

        // Then:  값이 JSON과 같다
        #expect(sectionExercise.id == id)
        #expect(sectionExercise.order == order)
        #expect(sectionExercise.recommendedSets == 2...3)
        #expect(sectionExercise.recommendedReps == 10...12)
        #expect(sectionExercise.recommendedWeight == 17.5...20.0)
        #expect(sectionExercise.recommendedTools == ["덤벨"])
    }

    @Test func 권장_값_키가_없는_JSON도_디코딩한다() throws {
        // Given: id, exerciseId, order만 있는 JSON
        let id         = 7
        let exerciseId = 34
        let order      = 2
        let json = """
            { "id": \(id), "exerciseId": \(exerciseId), "order": \(order) }
        """

        // When:  디코딩
        let dto = try JSONDecoder().decode(SectionExerciseDTO.self, from: Data(json.utf8))

        // Then:  권장 값과 도구는 모두 nil이다
        #expect(dto.id == id)
        #expect(dto.exerciseId == exerciseId)
        #expect(dto.order == order)
        #expect(dto.recommendedSetsMinimum == nil)
        #expect(dto.recommendedRepsMinimum == nil)
        #expect(dto.recommendedWeightMinimum == nil)
        #expect(dto.recommendedSecondsMinimum == nil)
        #expect(dto.recommendedRpeMinimum == nil)
        #expect(dto.recommendedTools == nil)
    }

    @Test func id가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: id가 빠진 JSON
        let json = """
            { "exerciseId": 34, "order": 2 }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SectionExerciseDTO.self, from: Data(json.utf8))
        }
    }

    @Test func exerciseId가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: exerciseId가 빠진 JSON
        let json = """
            { "id": 7, "order": 2 }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SectionExerciseDTO.self, from: Data(json.utf8))
        }
    }

    @Test func order가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: order가 빠진 JSON
        let json = """
            { "id": 7, "exerciseId": 34 }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SectionExerciseDTO.self, from: Data(json.utf8))
        }
    }

    // MARK: - 도우미

    private func isInvalidRange(_ error: any Error) -> Bool {
        guard let sectionExerciseError = error as? SectionExerciseDataError,
              case .invalidRange = sectionExerciseError else {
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

/// 필요한 값만 바꿔서 DTO를 만든다. 나머지는 nil이다.
private func makeDTO(
    id: Int = 1,
    exerciseId: Int = 1,
    recommendedSetsMinimum: Int? = nil,
    recommendedSetsMaximum: Int? = nil,
    recommendedRepsMinimum: Int? = nil,
    recommendedRepsMaximum: Int? = nil,
    recommendedWeightMinimum: Double? = nil,
    recommendedWeightMaximum: Double? = nil,
    recommendedSecondsMinimum: Int? = nil,
    recommendedSecondsMaximum: Int? = nil,
    recommendedRpeMinimum: Int? = nil,
    recommendedRpeMaximum: Int? = nil,
    recommendedTools: [String]? = nil,
    order: Int = 1
) -> SectionExerciseDTO {
    SectionExerciseDTO(
        id: id,
        exerciseId: exerciseId,
        recommendedSetsMinimum: recommendedSetsMinimum,
        recommendedSetsMaximum: recommendedSetsMaximum,
        recommendedRepsMinimum: recommendedRepsMinimum,
        recommendedRepsMaximum: recommendedRepsMaximum,
        recommendedWeightMinimum: recommendedWeightMinimum,
        recommendedWeightMaximum: recommendedWeightMaximum,
        recommendedSecondsMinimum: recommendedSecondsMinimum,
        recommendedSecondsMaximum: recommendedSecondsMaximum,
        recommendedRpeMinimum: recommendedRpeMinimum,
        recommendedRpeMaximum: recommendedRpeMaximum,
        recommendedTools: recommendedTools,
        order: order
    )
}
