//
//  ExerciseTests.swift
//  healthtrackerTests
//
//  Created by Dongwook Park on 7/20/26.
//

import Testing
import Foundation

@testable import healthtracker

@Test func 벤치프레스_생성_확인() {
    let exercise = PrescribedExercise(
        definition: ExerciseDefinition(name: "벤치프레스", videoURL: nil),
        targetSets: 3,
        targetReps: 10
    )
    
    #expect(exercise.definition.name == "벤치프레스")
    #expect(exercise.targetSets == 3)
    #expect(exercise.targetReps == 10)
    #expect(exercise.definition.videoURL == nil)
}

@Suite("RotationType And Exercise")
struct RotationTypeAndExerciseTests {
    @Test func 로테이션A_동작목록_확인() {
        let rotationA: RotationType = .a
        let exercises = [
            PrescribedExercise(
                definition: ExerciseDefinition(name: "데드버그", videoURL: "https://www.youtube.com/watch?v=bxn9FBrt4-A"),
                targetSets: 2,
                targetReps: 8
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "버드독", videoURL: "https://www.youtube.com/watch?v=ZdAHe9_HeEw"),
                targetSets: 2,
                targetReps: 8
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "글루트 브릿지", videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8"),
                targetSets: 2,
                targetReps: 12
            )
        ]
        
        #expect(rotationA == .a)
        #expect(exercises.count == 3)
    }

    @Test func 로테이션B_동작목록_확인() {
        let rotationB: RotationType = .b
        let exercises = [
            PrescribedExercise(
                definition: ExerciseDefinition(name: "시티드 케이블 로우", videoURL: "https://www.youtube.com/watch?v=EU7bOadUsNI"),
                targetSets: 3,
                targetReps: 12
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "랫폴다운(뉴트럴 그립)", videoURL: "https://www.youtube.com/watch?v=ywhh5jbw1PI"),
                targetSets: 3,
                targetReps: 12
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "페이스풀", videoURL: "https://www.youtube.com/watch?v=eTCBSFlCJ_s"),
                targetSets: 2,
                targetReps: 15
            )
        ]
        
        #expect(rotationB == .b)
        #expect(exercises.count == 3)
    }

    @Test func 로테이션C_동작목록_확인() {
        let rotationC: RotationType = .c
        let exercises = [
            PrescribedExercise(
                definition: ExerciseDefinition(name: "레그프레스(제한 ROM)", videoURL: "https://www.youtube.com/watch?v=8nm863C0c60"),
                targetSets: 3,
                targetReps: 12
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "고블릿 스쿼트(맨몸, 얕은 ROM)", videoURL: "https://www.youtube.com/watch?v=nfX7IFK9UNI"),
                targetSets: 3,
                targetReps: 10
            ),
            PrescribedExercise(
                definition: ExerciseDefinition(name: "글루트 브릿지", videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8"),
                targetSets: 2,
                targetReps: 12
            )
        ]
        
        #expect(rotationC == .c)
        #expect(exercises.count == 3)
    }
}


@Suite("WorkoutSession And ExerciseLog")
struct WorkoutSessionAndExerciseLogTests {
    @Test func 실제로_수행된_개수() {
        // Given: WorkoutSession에 ExerciseLog 3개 — 2개는 sets가 비어있지 않고, 1개는 sets가 빈 배열(동작을 건너뛴 경우)
        let workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.a,
            logs: [
                ExerciseLog(exerciseName: "데드버그", sets: [
                    SetPerformance(reps: 15, weight: 10.0, painLevel: 0)
                ]),
                ExerciseLog(exerciseName: "버드독", sets: [
                    SetPerformance(reps: 12, weight: 20.0, painLevel: 1)
                ]),
                ExerciseLog(exerciseName: "글루트 브릿지", sets: [])
            ]
        )
        
        // When: "수행된 동작 개수"를 구하는 계산 프로퍼티를 호출
        let result = workOutSession.logs.filter { $0.sets.count > 0 }.count
        
        // Then: 결과가 2
        #expect(result == 2)
    }
    
    @Test func 총_수행_세트_수() {
        // Given: 로그 A는 sets 3개, 로그 B는 sets 2개, 로그 C는 sets 0개
        let workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.b,
            logs: [
                ExerciseLog(exerciseName: "레그프레스(제한 ROM)", sets: [
                    SetPerformance(reps: 15, weight: 30.0, painLevel: 0),
                    SetPerformance(reps: 14, weight: 25.0, painLevel: 0),
                    SetPerformance(reps: 12, weight: 20.0, painLevel: 0)
                ]),
                ExerciseLog(exerciseName: "랫폴다운(뉴트럴 그립)", sets: [
                    SetPerformance(reps: 12, weight: 15.0, painLevel: 1),
                    SetPerformance(reps: 12, weight: 10.0, painLevel: 0)
                ]),
                ExerciseLog(exerciseName: "글루트 브릿지", sets: [
                    
                ])
            ]
        )
        
        // When: "총 세트 수"를 구하는 계산 프로퍼티 호출(reduce 활용 지점)
        let result = workOutSession.logs
            .map { $0.sets.count }
            .reduce(0) { $0 + $1 }
        
        // Then: 결과가 5
        #expect(result == 5)
    }
    
    @Test func 통증_있었던_세트만_추리기() {
        // Given: 여러 SetPerformance 중 일부만 painLevel이 non-nil
        let workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.c,
            logs: [
                ExerciseLog(exerciseName: "시티드 케이블 로우", sets: [
                    SetPerformance(reps: 15, weight: 30.0, painLevel: 0),
                    SetPerformance(reps: 14, weight: 25.0, painLevel: nil),
                    SetPerformance(reps: 12, weight: 20.0, painLevel: 0)
                ]),
                ExerciseLog(exerciseName: "고블릿 스쿼트(맨몸, 얕은 ROM)", sets: [
                    SetPerformance(reps: 12, weight: 15.0, painLevel: 1),
                    SetPerformance(reps: 12, weight: 10.0, painLevel: 0)
                ]),
                ExerciseLog(exerciseName: "글루트 브릿지", sets: [
                    SetPerformance(reps: 12, weight: nil, painLevel: 0),
                    SetPerformance(reps: 12, weight: nil, painLevel: 0)
                ])
            ]
        )
        
        // When: painLevel이 0보다 큰 세트만 걸러내는 계산 프로퍼티 호출(filter + Optional 처리 동시 연습)
        let result = workOutSession.logs
            .flatMap { $0.sets }
            .filter { ($0.painLevel ?? 0) > 0 }
            .count
        
        // Then: 예상한 개수만 나옴
        #expect(result == 1)
    }
    
    @Test func 정상_로그는_성공적으로_추가된다() throws {
        // Given: reps가 양수인 유효한 SetPerformance
        var workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.a,
            logs: []
        )
        let exerciseLog = ExerciseLog(exerciseName: "데드버그", sets: [
            SetPerformance(reps: 15, weight: 10.0, painLevel: 0)
        ])
        
        // When: session.addLog(...) 호출
        try workOutSession.addLog(exerciseLog)
        
        // Then: 에러 없이 통과하고, session.logs(또는 해당 로그의 sets) 개수가 하나 늘어남
        #expect(workOutSession.logs.count == 1)
        #expect(workOutSession.logs.map { $0.sets.count }.reduce(0) { $0 + $1 } == 1)
    }
    
    @Test func 음수_reps는_에러를_던진다() {
        // Given: reps가 -1인 SetPerformance
        var workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.a,
            logs: []
        )
        let exerciseLog = ExerciseLog(exerciseName: "데드버그", sets: [
            SetPerformance(reps: -15, weight: 10.0, painLevel: 0)
        ])
        
        // When: addLog(...) 호출
        // Then: 에러가 던져짐 — 그냥 결과값을 비교하는 게 아니라 "에러가 던져지는 것 자체"를 검증해야 한다
        #expect(throws: ValidationError.negativeValue) {
            try workOutSession.addLog(exerciseLog)
        }
    }
    
    @Test func 존재하지_않는_동작_이름은_에러를_던진다() {
        // Given: RotationType의 Exercise 목록에 없는 이름
        var workOutSession = WorkoutSession(
            date: Date(),
            rotationType: RotationType.c,
            logs: []
        )
        let exerciseLog = ExerciseLog(exerciseName: "데드버그", sets: [
            SetPerformance(reps: 15, weight: 10.0, painLevel: 0)
        ])
        
        // When: addLog(...) 호출
        // Then: 에러가 던져짐(#expect(throws:)로 확인)
        #expect(throws: ValidationError.illegalExercise) {
            try workOutSession.addLog(exerciseLog)
        }
    }
    
    func ageLabel(_ age: Int?) -> String {
        guard let age else {
            return "미입력"
        }
        
        guard age >= 0 else {
            return "잘못된 값"
        }
        return "\(age)세"
    }
    
    @Test func guard_연습_1() {
        #expect(ageLabel(nil) == "미입력")
        #expect(ageLabel(-1) == "잘못된 값")
        #expect(ageLabel(14) == "14세")
    }
}
