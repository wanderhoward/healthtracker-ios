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
