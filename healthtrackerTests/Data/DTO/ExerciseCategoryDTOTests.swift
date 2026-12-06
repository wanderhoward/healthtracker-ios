//
//  ExerciseCategoryDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing

@testable import healthtracker

@Suite("ExerciseCategory DTO Unit Test")
struct ExerciseCategoryDTOTests {
    @Test func code와_name을_도메인으로_옮긴다() {
        // Given: ExerciseCategoryDTO(code: "WARMUP", name: "워밍업")을 만듭니다.
        //        멤버와이즈 이니셜라이저가 nonisolated라 안 되면, JSON Data를 디코딩하는 방식으로 만드세요.
        let code = "WARMUP"
        let name = "워밍업"
        let exerciseCategoryDTO = ExerciseCategoryDTO(code: code, name: name)
        
        //  When: toDomain()을 호출합니다.
        let exerciseCategory = exerciseCategoryDTO.toDomain()
        
        //  Then: code, name, id가 "WARMUP"으로 같습니다.
        #expect(exerciseCategory.code == code)
        #expect(exerciseCategory.id   == code)
        #expect(exerciseCategory.name == name)
    }

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: code, name을 가진 JSON 한 건
        let code = "WARMUP"
        let name = "워밍업"
        let json = """
            { "code": "\(code)", "name": "\(name)" }
        """

        // When:  디코딩 후 toDomain() 호출
        let exerciseCategoryDTO = try JSONDecoder().decode(ExerciseCategoryDTO.self, from: Data(json.utf8))
        let exerciseCategory = exerciseCategoryDTO.toDomain()

        // Then:  도메인 값이 JSON과 같다
        #expect(exerciseCategory == ExerciseCategory(code: code, name: name))
    }

    @Test func code가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: code가 빠진 JSON
        let name = "워밍업"
        let json = """
            { "name": "\(name)" }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseCategoryDTO.self, from: Data(json.utf8))
        }
    }

    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let code = "WARMUP"
        let json = """
            { "code": "\(code)" }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseCategoryDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_JSON이면_디코딩_에러를_던진다() {
        // Given: 필수 값(code, name)이 모두 빠진 JSON
        let json = "{}"

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseCategoryDTO.self, from: Data(json.utf8))
        }
    }
}
