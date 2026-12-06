//
//  ExerciseMethodDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing

@testable import healthtracker

@Suite("ExerciseMethod DTO Unit Test")
struct ExerciseMethodDTOTests {
    @Test func code와_name과_플래그를_도메인으로_옮긴다() {
        // Given: 횟수+유지형(REPS_HOLD) DTO
        let code = "REPS_HOLD"
        let name = "횟수+유지형"
        let usesSets = true
        let usesReps = true
        let usesSeconds = true
        let usesWeight = true
        let usesRpe = false
        let dto = ExerciseMethodDTO(
            code: code,
            name: name,
            usesSets: usesSets,
            usesReps: usesReps,
            usesSeconds: usesSeconds,
            usesWeight: usesWeight,
            usesRpe: usesRpe
        )

        // When:  toDomain() 호출
        let method = dto.toDomain()

        // Then:  모든 값이 같고 id는 code와 같다
        #expect(method.code == code)
        #expect(method.id == code)
        #expect(method.name == name)
        #expect(method.usesSets == usesSets)
        #expect(method.usesReps == usesReps)
        #expect(method.usesSeconds == usesSeconds)
        #expect(method.usesWeight == usesWeight)
        #expect(method.usesRpe == usesRpe)
    }

    @Test func 유산소는_세트와_횟수를_쓰지_않는다() throws {
        // Given: CARDIO 방식 JSON (시간과 강도만 사용)
        let code = "CARDIO"
        let name = "지속 시간+강도형"
        let usesSets = false
        let usesReps = false
        let usesSeconds = true
        let usesWeight = false
        let usesRpe = true
        let json = """
            {
              "code": "\(code)", 
              "name": "\(name)",
              "usesSets": \(usesSets), 
              "usesReps": \(usesReps), 
              "usesSeconds": \(usesSeconds),
              "usesWeight": \(usesWeight), 
              "usesRpe": \(usesRpe)
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let dto = try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        let method = dto.toDomain()

        // Then:  플래그가 JSON과 같다
        #expect(method.usesSets == usesSets)
        #expect(method.usesReps == usesReps)
        #expect(method.usesSeconds == usesSeconds)
        #expect(method.usesWeight == usesWeight)
        #expect(method.usesRpe == usesRpe)
    }

    @Test func 플래그가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: usesRpe가 빠진 JSON
        let code = "REPS"
        let name = "횟수형"
        let json = """
            {
              "code": "\(code)", 
              "name": "\(name)",
              "usesSets": true, 
              "usesReps": true, 
              "usesSeconds": false, 
              "usesWeight": true
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func code가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: code가 빠진 JSON
        let name = "횟수형"
        let usesSets = true
        let usesReps = true
        let usesSeconds = false
        let usesWeight = true
        let usesRpe = false
        let json = """
            {
              "name": "\(name)",
              "usesSets": \(usesSets),
              "usesReps": \(usesReps),
              "usesSeconds": \(usesSeconds),
              "usesWeight": \(usesWeight),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let code = "REPS"
        let usesSets = true
        let usesReps = true
        let usesSeconds = false
        let usesWeight = true
        let usesRpe = false
        let json = """
            {
              "code": "\(code)",
              "usesSets": \(usesSets),
              "usesReps": \(usesReps),
              "usesSeconds": \(usesSeconds),
              "usesWeight": \(usesWeight),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func usesSets가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: usesSets가 빠진 JSON
        let code = "REPS"
        let name = "횟수형"
        let usesReps = true
        let usesSeconds = false
        let usesWeight = true
        let usesRpe = false
        let json = """
            {
              "code": "\(code)",
              "name": "\(name)",
              "usesReps": \(usesReps),
              "usesSeconds": \(usesSeconds),
              "usesWeight": \(usesWeight),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func usesReps가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: usesReps가 빠진 JSON
        let code = "REPS"
        let name = "횟수형"
        let usesSets = true
        let usesSeconds = false
        let usesWeight = true
        let usesRpe = false
        let json = """
            {
              "code": "\(code)",
              "name": "\(name)",
              "usesSets": \(usesSets),
              "usesSeconds": \(usesSeconds),
              "usesWeight": \(usesWeight),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func usesSeconds가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: usesSeconds가 빠진 JSON
        let code = "REPS"
        let name = "횟수형"
        let usesSets = true
        let usesReps = true
        let usesWeight = true
        let usesRpe = false
        let json = """
            {
              "code": "\(code)",
              "name": "\(name)",
              "usesSets": \(usesSets),
              "usesReps": \(usesReps),
              "usesWeight": \(usesWeight),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func usesWeight가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: usesWeight가 빠진 JSON
        let code = "REPS"
        let name = "횟수형"
        let usesSets = true
        let usesReps = true
        let usesSeconds = false
        let usesRpe = false
        let json = """
            {
              "code": "\(code)",
              "name": "\(name)",
              "usesSets": \(usesSets),
              "usesReps": \(usesReps),
              "usesSeconds": \(usesSeconds),
              "usesRpe": \(usesRpe)
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_JSON이면_디코딩_에러를_던진다() {
        // Given: 필수 값이 모두 빠진 JSON
        let json = "{}"

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseMethodDTO.self, from: Data(json.utf8))
        }
    }
}
