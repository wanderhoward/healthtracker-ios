//
//  TrainingProgramDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("TrainingProgram DTO Unit Test")
struct TrainingProgramDTOTests {
    @Test func code와_name을_도메인으로_옮긴다() {
        // Given: TrainingProgramDTO(code: "CORRECTION", name: "교정")
        let code = "CORRECTION"
        let name = "교정"
        let dto = TrainingProgramDTO(code: code, name: name)

        // When:  toDomain() 호출
        let domain = dto.toDomain()

        // Then:  code, name이 같고 id는 code와 같다
        #expect(domain.code == code)
        #expect(domain.name == name)
        #expect(domain.id == code)
    }

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: code, name을 가진 JSON 한 건
        let code = "CORRECTION"
        let name = "교정"
        let json = """
            { "code": "\(code)", "name": "\(name)" }
        """

        // When:  디코딩 후 toDomain() 호출
        let dto = try JSONDecoder().decode(TrainingProgramDTO.self, from: Data(json.utf8))
        let domain = dto.toDomain()

        // Then:  도메인 값이 JSON과 같다
        #expect(domain == TrainingProgram(code: code, name: name))
    }

    @Test func code가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: code가 빠진 JSON
        let name = "교정"
        let json = """
            { "name": "\(name)" }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TrainingProgramDTO.self, from: Data(json.utf8))
        }
    }

    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let code = "CORRECTION"
        let json = """
            { "code": "\(code)" }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TrainingProgramDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_JSON이면_디코딩_에러를_던진다() {
        // Given: 필수 값(code, name)이 모두 빠진 JSON
        let json = "{}"

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(TrainingProgramDTO.self, from: Data(json.utf8))
        }
    }
}
