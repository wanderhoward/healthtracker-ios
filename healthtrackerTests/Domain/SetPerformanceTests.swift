//
//  SetPerformanceTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/3/26.
//

import Foundation
import Testing

@testable import healthtracker

@Suite("SetPerformance Unit Tests")
struct SetPerformanceTests {
        
    @Test func 음수_reps는_에러를_던진다() {
        // Given: reps가 음수(-15)이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: negativeValue 에러가 던져짐 — 결과값 비교가 아니라 "에러가 던져지는 것 자체"를 검증한다
        #expect(throws: ValidationError.negativeValue) {
            try SetPerformance(reps: -15, weight: 10.0, painLevel: 0)
        }
    }
    
    
    @Test(arguments: [0, 1, 2])
    func reps의_값이_정상이면_생성에_성공한다(reps: Int) throws {
        // Given: 허용되는 reps(0, 1, 2 — 0은 경계값)이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        let setPerformance = try SetPerformance(reps: reps, weight: 2.5, painLevel: 9)
        
        // Then: 에러 없이 생성되고 reps가 입력값 그대로 유지됨
        #expect(setPerformance.reps == reps)
    }
    
    @Test func 음수_weight은_에러를_던진다() {
        // Given: weight가 음수(-10.0)이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: negativeValue 에러가 던져짐 — 결과값 비교가 아니라 "에러가 던져지는 것 자체"를 검증한다
        #expect(throws: ValidationError.negativeValue) {
            try SetPerformance(reps: 3, weight: -10.0, painLevel: 1)
        }
    }
    
    @Test(arguments: [nil, 0.0, 10.5])
    func weight의_값이_정상이면_생성에_성공한다(weight: Double?) throws {
        // Given: 허용되는 weight(nil, 0.0, 10.5 — 0.0은 경계값)이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        let setPerformance = try SetPerformance(reps: 3, weight: weight, painLevel: 9)
        
        // Then: 에러 없이 생성되고 weight가 입력값 그대로 유지됨
        #expect(setPerformance.weight == weight)
    }
    
    @Test func 음수_painLevel은_에러를_던진다() {
        // Given: painLevel이 음수(-1)이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: negativeValue 에러가 던져짐 — 결과값 비교가 아니라 "에러가 던져지는 것 자체"를 검증한다
        #expect(throws: ValidationError.negativeValue) {
            try SetPerformance(reps: 3, weight: 10.0, painLevel: -1)
        }
    }
    
    @Test func painLevel이_10보다_크면_에러를_던진다() {
        // Given: painLevel이 최대값(10)을 넘는 11이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: tooHigh 에러가 던져짐 — 결과값 비교가 아니라 "에러가 던져지는 것 자체"를 검증한다
        #expect(throws: ValidationError.tooHigh) {
            try SetPerformance(reps: 3, weight: 10.0, painLevel: 11)
        }
    }
    
    @Test(arguments: [nil, 0, 10])
    func painLevel이_값이_정상이면_생성에_성공한다(painLevel: Int?) throws {
        // Given: 유효한 reps, weight와 허용되는 painLevel(nil, 0, 10 — 경계값 포함)
        // When: SetPerformance를 생성하면
        let setPerformance = try SetPerformance(reps: 15, weight: 10.0, painLevel: painLevel)
        
        // Then: 에러 없이 생성되고 painLevel이 입력값 그대로 유지됨
        #expect(setPerformance.painLevel == painLevel)
    }

    @Test func reps가_경계값_바로_아래인_음수_1이면_에러를_던진다() {
        // Given: reps가 0 바로 아래인 -1이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: negativeValue 에러가 던져짐 — 0은 허용, -1부터 거부되는 경계를 고정한다
        #expect(throws: ValidationError.negativeValue) {
            try SetPerformance(reps: -1, weight: 10.0, painLevel: 0)
        }
    }

    @Test func weight가_경계값_바로_아래인_음수_0점1이면_에러를_던진다() {
        // Given: weight가 0.0 바로 아래인 -0.1이고 나머지 값은 정상인 입력
        // When: SetPerformance를 생성하면
        // Then: negativeValue 에러가 던져짐 — 0.0은 허용, 음수부터 거부되는 경계를 고정한다
        #expect(throws: ValidationError.negativeValue) {
            try SetPerformance(reps: 3, weight: -0.1, painLevel: 0)
        }
    }

    @Test func weight가_nil이어도_painLevel_검증은_수행된다() {
        // Given: weight가 nil이고 painLevel이 최대값을 넘는 11인 입력 (guard let 조기 return 버그의 회귀 방지)
        // When: SetPerformance를 생성하면
        // Then: tooHigh 에러가 던져짐 — weight가 없어도 통증 검증을 건너뛰지 않는다
        #expect(throws: ValidationError.tooHigh) {
            try SetPerformance(reps: 3, weight: nil, painLevel: 11)
        }
    }
}
