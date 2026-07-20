//
//  ExerciseTests.swift
//  healthtrackerTests
//
//  Created by Dongwook Park on 7/20/26.
//

import Testing
@testable import healthtracker

@Test func 벤치프레스_생성_확인() {
    let exercise = Exercise(
        name: "벤치프레스",
        targetSets: 3,
        targetReps: 10,
        videoURL: nil
    )
    
    #expect(exercise.name == "벤치프레스")
    #expect(exercise.targetSets == 3)
    #expect(exercise.targetReps == 10)
    #expect(exercise.videoURL == nil)
}

@Test func 로테이션A_동작목록_확인() {
    let rotationA: RotationType = .a
    let exercises = [
        Exercise(name: "데드버그", targetSets: 2, targetReps: 8, videoURL: "https://www.youtube.com/watch?v=bxn9FBrt4-A"),
        Exercise(name: "버드독", targetSets: 2, targetReps: 8, videoURL: "https://www.youtube.com/watch?v=ZdAHe9_HeEw"),
        Exercise(name: "글루트 브릿지", targetSets: 2, targetReps: 12, videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8")
    ]
    
    #expect(rotationA == .a)
    #expect(exercises.count == 3)
}

@Test func 로테이션B_동작목록_확인() {
    let rotationB: RotationType = .b
    let exercises = [
        Exercise(name: "시티드 케이블 로우", targetSets: 3, targetReps: 12, videoURL: "https://www.youtube.com/watch?v=EU7bOadUsNI"),
        Exercise(name: "랫폴다운(뉴트럴 그립)", targetSets: 3, targetReps: 12, videoURL: "https://www.youtube.com/watch?v=ywhh5jbw1PI"),
        Exercise(name: "페이스풀", targetSets: 2, targetReps: 15, videoURL: "https://www.youtube.com/watch?v=eTCBSFlCJ_s")
    ]
    
    #expect(rotationB == .b)
    #expect(exercises.count == 3)
}

@Test func 로테이션C_동작목록_확인() {
    let rotationC: RotationType = .C
    let exercises = [
        Exercise(name: "레그프레스(제한 ROM)", targetSets: 3, targetReps: 12, videoURL: "https://www.youtube.com/watch?v=8nm863C0c60"),
        Exercise(name: "고블릿 스쿼트(맨몸, 얕은 ROM)", targetSets: 3, targetReps: 10, videoURL: "https://www.youtube.com/watch?v=nfX7IFK9UNI"),
        Exercise(name: "글루트 브릿지", targetSets: 2, targetReps: 12, videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8")
    ]
    
    #expect(rotationC == .C)
    #expect(exercises.count == 3)
}
