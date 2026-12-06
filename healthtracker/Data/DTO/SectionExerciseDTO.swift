//
//  SectionExerciseDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//

nonisolated struct SectionExerciseDTO: Decodable {
    let id: Int
    let exerciseId: Int
    let recommendedSetsMinimum: Int?        // 최소 권장 세트 수
    let recommendedSetsMaximum: Int?        // 최대 권장 세트 수
    let recommendedRepsMinimum: Int?        // 최소 세트별 권장하는 동작 수
    let recommendedRepsMaximum: Int?        // 최대 세트별 권장하는 동작 수
    let recommendedWeightMinimum: Double?   // 최소 권장 무게 (kg)
    let recommendedWeightMaximum: Double?   // 최대 권장 무게 (kg)
    let recommendedSecondsMinimum: Int?     // 최소 권장 유지·지속 시간 (초)
    let recommendedSecondsMaximum: Int?     // 최대 권장 유지·지속 시간 (초)
    let recommendedRpeMinimum: Int?         // 최소 권장 운동 강도 (RPE)
    let recommendedRpeMaximum: Int?         // 최대 권장 운동 강도 (RPE)
    let recommendedTools: [String]?
    let order: Int                          // 구간 안에서의 운동 순서

    func toDomain(exercises: [Exercise]) throws -> SectionExercise {
        let findExercise = exercises.first { exercise in
            exercise.id == self.exerciseId
        }

        guard let findExercise else {
            throw SectionExerciseDataError.exerciseNotFound("Exercise ID is invalid value : \(exerciseId)")
        }

        let sets = try makeRange(
            name: "Sets",
            minimum: recommendedSetsMinimum,
            maximum: recommendedSetsMaximum
        )
        let reps = try makeRange(
            name: "Reps",
            minimum: recommendedRepsMinimum,
            maximum: recommendedRepsMaximum
        )
        let weight = try makeRange(
            name: "Weight",
            minimum: recommendedWeightMinimum,
            maximum: recommendedWeightMaximum
        )
        let seconds = try makeRange(
            name: "Seconds",
            minimum: recommendedSecondsMinimum,
            maximum: recommendedSecondsMaximum
        )
        let rpe = try makeRange(
            name: "Rpe",
            minimum: recommendedRpeMinimum,
            maximum: recommendedRpeMaximum
        )

        let method = findExercise.method
        try validateUsage(
            name: "Sets",
            hasValue: sets != nil,
            isUsed: method.usesSets,
            isRequired: true,
            methodCode: method.code
        )
        try validateUsage(
            name: "Reps",
            hasValue: reps != nil,
            isUsed: method.usesReps,
            isRequired: true,
            methodCode: method.code
        )
        try validateUsage(
            name: "Weight",
            hasValue: weight != nil,
            isUsed: method.usesWeight,
            isRequired: false,
            methodCode: method.code
        )
        try validateUsage(
            name: "Seconds",
            hasValue: seconds != nil,
            isUsed: method.usesSeconds,
            isRequired: true,
            methodCode: method.code
        )
        try validateUsage(
            name: "Rpe",
            hasValue: rpe != nil,
            isUsed: method.usesRpe,
            isRequired: true,
            methodCode: method.code
        )

        return SectionExercise(
            id: id,
            exercise: findExercise,
            recommendedSets: sets,
            recommendedReps: reps,
            recommendedWeight: weight,
            recommendedSeconds: seconds,
            recommendedRpe: rpe,
            recommendedTools: recommendedTools,
            order: order
        )
    }

    /// 최소와 최대가 모두 없으면 nil, 모두 있고 최소 <= 최대이면 범위, 그 외에는 에러.
    /// 범위(`...`)는 최소가 최대보다 크면 실행 중에 죽으므로 검증한 뒤에 만든다.
    private func makeRange<T: Comparable>(
        name: String,
        minimum: T?,
        maximum: T?
    ) throws -> ClosedRange<T>? {
        switch (minimum, maximum) {
        case (nil, nil):
            return nil
        case let (minimum?, maximum?):
            guard minimum <= maximum else {
                throw SectionExerciseDataError.invalidRange("Recommended \(name) minimum is greater than maximum : \(minimum) > \(maximum)")
            }
            return minimum...maximum
        default:
            throw SectionExerciseDataError.invalidRange("Recommended \(name) needs both minimum and maximum")
        }
    }

    /// 운동 방식이 쓰는데(필수) 값이 없으면 에러. 방식이 쓰지 않는 값이 있어도 에러를 던지지 않는다.
    private func validateUsage(
        name: String,
        hasValue: Bool,
        isUsed: Bool,
        isRequired: Bool,
        methodCode: String
    ) throws {
        if !hasValue && isUsed && isRequired {
            throw SectionExerciseDataError.methodMismatch("Method \(methodCode) requires Recommended \(name)")
        }
    }
}
