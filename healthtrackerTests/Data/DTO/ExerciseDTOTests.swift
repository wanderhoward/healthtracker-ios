//
//  ExerciseDTOTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing

@testable import healthtracker

@Suite("Exercise DTO Unit Test")
struct ExerciseDTOTests {
    
    @Test func 코드가_모두_존재하면_연결된_Exercise를_만든다() throws {
        // Given: categoryCode "WARMUP", methodCode "REPS", focusAreaCode "GLUTE"를 가진 ExerciseDTO(id, name, title, summary, videoURL 포함)
        //        + 같은 code의 카테고리, 방식, 부위 각 1개
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        
        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        
        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        let exerciseCategory = ExerciseCategory(code: exerciseCategoryCode, name: exerciseCategoryName)
        let exerciseMethod   = ExerciseMethod(
            code: exerciseMethodCode,
            name: exerciseMethodName,
            usesSets: exerciseMethodUsesSets,
            usesReps: exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight: exerciseMethodUsesWeight,
            usesRpe: exerciseMethodUsesRpe
        )
        let focusArea        = FocusArea(code: focusAreaCode, name: focusAreaName)
        
        // When:  toDomain(exerciseCategories:exerciseMethods:focusAreas:)
        let exercise = try exerciseDTO.toDomain(exerciseCategories: [exerciseCategory], exerciseMethods: [exerciseMethod], focusAreas: [focusArea])
        
        // Then:  id, name, title, summary, videoURL이 같고
        //        category, method, focusArea가 목록의 해당 항목과 같다
        expectExercise(
            exercise: exercise,
            id: id,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL,
            exerciseCategoryCode: exerciseCategoryCode,
            exerciseCategoryName: exerciseCategoryName,
            exerciseMethodCode: exerciseMethodCode,
            exerciseMethodName: exerciseMethodName,
            exerciseMethodUsesSets: exerciseMethodUsesSets,
            exerciseMethodUsesReps: exerciseMethodUsesReps,
            exerciseMethodUsesSeconds: exerciseMethodUsesSeconds,
            exerciseMethodUsesWeight: exerciseMethodUsesWeight,
            exerciseMethodUsesRpe: exerciseMethodUsesRpe,
            focusAreaCode: focusAreaCode,
            focusAreaName: focusAreaName
        )
    }
    
    @Test func title과_summary와_videoURL이_없어도_변환한다() throws {
        // Given: title, summary, videoURL이 nil인 ExerciseDTO
        let id                = 34
        let name              = "힙 힌지 연습"
        let title: String?    = nil
        let summary: String?  = nil
        let videoURL: String? = nil
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        
        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        
        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        let exerciseCategory = ExerciseCategory(code: exerciseCategoryCode, name: exerciseCategoryName)
        let exerciseMethod   = ExerciseMethod(
            code: exerciseMethodCode,
            name: exerciseMethodName,
            usesSets: exerciseMethodUsesSets,
            usesReps: exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight: exerciseMethodUsesWeight,
            usesRpe: exerciseMethodUsesRpe
        )
        let focusArea        = FocusArea(code: focusAreaCode, name: focusAreaName)
        
        // When:  toDomain
        let exercise = try exerciseDTO.toDomain(exerciseCategories: [exerciseCategory], exerciseMethods: [exerciseMethod], focusAreas: [focusArea])
        
        // Then:  세 값이 모두 nil이다
        expectExercise(
            exercise: exercise,
            id: id,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL,
            exerciseCategoryCode: exerciseCategoryCode,
            exerciseCategoryName: exerciseCategoryName,
            exerciseMethodCode: exerciseMethodCode,
            exerciseMethodName: exerciseMethodName,
            exerciseMethodUsesSets: exerciseMethodUsesSets,
            exerciseMethodUsesReps: exerciseMethodUsesReps,
            exerciseMethodUsesSeconds: exerciseMethodUsesSeconds,
            exerciseMethodUsesWeight: exerciseMethodUsesWeight,
            exerciseMethodUsesRpe: exerciseMethodUsesRpe,
            focusAreaCode: focusAreaCode,
            focusAreaName: focusAreaName
        )
    }

    
    @Test func 여러_항목_중_code가_같은_것을_연결한다() throws {
        // Given: 카테고리 2~3개, 방식 2~3개, 부위 2~3개이고 DTO의 code는 각각 가운데 항목
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "CORE_HIP"
        let exerciseCategoryName = "코어 고관절"
        
        let exerciseMethodCode        = "CARDIO"
        let exerciseMethodName        = "지속 시간+강도형"
        let exerciseMethodUsesSets    = false
        let exerciseMethodUsesReps    = false
        let exerciseMethodUsesSeconds = true
        let exerciseMethodUsesWeight  = false
        let exerciseMethodUsesRpe     = true
        
        let focusAreaCode = "ILIOPSOAS"
        let focusAreaName = "장요근"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        let exerciseCategories = [
            ExerciseCategory(code: "WARMUP", name: "워밍업"),
            ExerciseCategory(code: exerciseCategoryCode, name: exerciseCategoryName),
            ExerciseCategory(code: "UPPER_PULL_SCAPULA", name: "상체 당기기 견갑")
        ]
        let exerciseMethods    = [
            ExerciseMethod(
                code: "REPS",
                name: "횟수형",
                usesSets: true,
                usesReps: true,
                usesSeconds: false,
                usesWeight: true,
                usesRpe: false
            ),
            ExerciseMethod(
                code: "HOLD",
                name: "시간 유지형",
                usesSets: true,
                usesReps: false,
                usesSeconds: true,
                usesWeight: true,
                usesRpe: false
            ),
            ExerciseMethod(
                code       : exerciseMethodCode,
                name       : exerciseMethodName,
                usesSets   : exerciseMethodUsesSets,
                usesReps   : exerciseMethodUsesReps,
                usesSeconds: exerciseMethodUsesSeconds,
                usesWeight : exerciseMethodUsesWeight,
                usesRpe    : exerciseMethodUsesRpe
            )
        ]
        let focusAreas        = [
            FocusArea(code: "GLUTE", name: "둔근"),
            FocusArea(code: focusAreaCode, name: focusAreaName),
            FocusArea(code: "LUMBAR_STABILITY", name: "허리 안정화")
        ]
        
        // When:  toDomain
        let exercise = try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)
        
        // Then:  category.code, method.code, focusArea.code가 DTO의 code와 같다
        expectExercise(
            exercise: exercise,
            id: id,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL,
            exerciseCategoryCode: exerciseCategoryCode,
            exerciseCategoryName: exerciseCategoryName,
            exerciseMethodCode: exerciseMethodCode,
            exerciseMethodName: exerciseMethodName,
            exerciseMethodUsesSets: exerciseMethodUsesSets,
            exerciseMethodUsesReps: exerciseMethodUsesReps,
            exerciseMethodUsesSeconds: exerciseMethodUsesSeconds,
            exerciseMethodUsesWeight: exerciseMethodUsesWeight,
            exerciseMethodUsesRpe: exerciseMethodUsesRpe,
            focusAreaCode: focusAreaCode,
            focusAreaName: focusAreaName
        )
    }
    
    private func expectExercise(
        exercise: Exercise,
        id: Int,
        name: String,
        title: String?,
        summary: String?,
        videoURL: String?,
        exerciseCategoryCode: String,
        exerciseCategoryName: String,
        exerciseMethodCode: String,
        exerciseMethodName: String,
        exerciseMethodUsesSets: Bool,
        exerciseMethodUsesReps: Bool,
        exerciseMethodUsesSeconds: Bool,
        exerciseMethodUsesWeight: Bool,
        exerciseMethodUsesRpe: Bool,
        focusAreaCode: String,
        focusAreaName: String
    ) {
        #expect(exercise.id       == id)
        #expect(exercise.name     == name)
        #expect(exercise.title    == title)
        #expect(exercise.summary  == summary)
        #expect(exercise.videoURL == videoURL)
        
        #expect(exercise.category.id   == exerciseCategoryCode)
        #expect(exercise.category.code == exerciseCategoryCode)
        #expect(exercise.category.name == exerciseCategoryName)
        
        #expect(exercise.method.id          == exerciseMethodCode)
        #expect(exercise.method.code        == exerciseMethodCode)
        #expect(exercise.method.name        == exerciseMethodName)
        #expect(exercise.method.usesSets    == exerciseMethodUsesSets)
        #expect(exercise.method.usesReps    == exerciseMethodUsesReps)
        #expect(exercise.method.usesSeconds == exerciseMethodUsesSeconds)
        #expect(exercise.method.usesWeight  == exerciseMethodUsesWeight)
        #expect(exercise.method.usesRpe     == exerciseMethodUsesRpe)
        
        #expect(exercise.focusArea.id   == focusAreaCode)
        #expect(exercise.focusArea.code == focusAreaCode)
        #expect(exercise.focusArea.name == focusAreaName)
    }

    
    @Test func 없는_categoryCode면_exerciseCategoryNotFound를_던진다() {
        // Given: categoryCode만 목록에 없는 DTO
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "LOWER_BALANCE"
        
        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        
        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        let exerciseCategories = ExerciseCategory.makes()
        let exerciseMethods    = ExerciseMethod.makes(
            code       : exerciseMethodCode,
            name       : exerciseMethodName,
            usesSets   : exerciseMethodUsesSets,
            usesReps   : exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight : exerciseMethodUsesWeight,
            usesRpe    : exerciseMethodUsesRpe
        )
        let focusAreas        = FocusArea.makes(code: focusAreaCode, name: focusAreaName)
        
        // When/Then: toDomain이 ExerciseDataError.exerciseCategoryNotFound를 던진다
        #expect(throws: ExerciseDataError.exerciseCategoryNotFound("Exercise Category code is invalid value : \(exerciseCategoryCode)")) {
            try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)
        }
    }

    @Test func 없는_methodCode면_exerciseMethodNotFound를_던진다() {
        // Given: methodCode만 목록에 없는 DTO
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        
        let exerciseMethodCode        = "REPS_HOLD"
        
        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        let exerciseCategories = ExerciseCategory.makes(code: exerciseCategoryCode, name: exerciseCategoryName)
        let exerciseMethods    = ExerciseMethod.makes()
        let focusAreas        = FocusArea.makes(code: focusAreaCode, name: focusAreaName)
        
        // When/Then: ExerciseDataError.exerciseMethodNotFound
        #expect(throws: ExerciseDataError.exerciseMethodNotFound("Exercise Method code is invalid value : \(exerciseMethodCode)")) {
            try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)
        }
    }

    @Test func 없는_focusAreaCode면_focusAreaNotFound를_던진다() {
        // Given: focusAreaCode만 목록에 없는 DTO
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        
        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        
        let focusAreaCode = "PELVIC_FLOOR"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        
        let exerciseCategories = ExerciseCategory.makes(code: exerciseCategoryCode, name: exerciseCategoryName)
        let exerciseMethods    = ExerciseMethod.makes(
            code       : exerciseMethodCode,
            name       : exerciseMethodName,
            usesSets   : exerciseMethodUsesSets,
            usesReps   : exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight : exerciseMethodUsesWeight,
            usesRpe    : exerciseMethodUsesRpe
        )
        let focusAreas        = FocusArea.makes()
        
        // When/Then: ExerciseDataError.focusAreaNotFound
        #expect(throws: ExerciseDataError.focusAreaNotFound("Focus Area code is invalid value : \(focusAreaCode)")) {
            try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)
        }
    }

    
    @Test func 카테고리_목록이_비어_있으면_exerciseCategoryNotFound를_던진다() {
        // Given: 올바른 DTO + exerciseCategories: [] (방식, 부위는 정상)
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseMethodCode   = "REPS"
        let focusAreaCode        = "GLUTE"
        
        let exerciseDTO      = ExerciseDTO(
            id: id,
            categoryCode: exerciseCategoryCode,
            methodCode: exerciseMethodCode,
            focusAreaCode: focusAreaCode,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL
        )
        
        let exerciseCategories: [ExerciseCategory] = []
        let exerciseMethods    = ExerciseMethod.makes()
        let focusAreas        = FocusArea.makes()
        
        // When/Then: ExerciseDataError.exerciseCategoryNotFound
        #expect(throws: ExerciseDataError.exerciseCategoryNotFound("Exercise Category code is invalid value : \(exerciseCategoryCode)")) {
            try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)
        }
    }

    @Test func JSON을_디코딩해_도메인으로_옮긴다() throws {
        // Given: 모든 값을 가진 JSON 한 건
        let id       = 34
        let name     = "힙 힌지 연습"
        let title    = "힙 힌지 연습 (맨몸)"
        let summary  = "힙 힌지 연습 (맨몸) 요약"
        let videoURL = "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
        
        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        let exerciseCategories   = ExerciseCategory.makes(code: exerciseCategoryCode, name: exerciseCategoryName)
        
        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        let exerciseMethods           = ExerciseMethod.makes(
            code       : exerciseMethodCode,
            name       : exerciseMethodName,
            usesSets   : exerciseMethodUsesSets,
            usesReps   : exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight : exerciseMethodUsesWeight,
            usesRpe    : exerciseMethodUsesRpe
        )
        
        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        let focusAreas    = FocusArea.makes(code: focusAreaCode, name: focusAreaName)
        
        let json = """
            { 
                "id": \(id),
                "categoryCode": "\(exerciseCategoryCode)",
                "methodCode": "\(exerciseMethodCode)",
                "focusAreaCode": "\(focusAreaCode)",
                "name": "\(name)",
                "title": "\(title)",
                "summary": "\(summary)",
                "videoURL": "\(videoURL)"
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let exerciseDTO = try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        let exercise    = try exerciseDTO.toDomain(exerciseCategories: exerciseCategories, exerciseMethods: exerciseMethods, focusAreas: focusAreas)

        // Then:  도메인 값이 JSON과 같다
        expectExercise(
            exercise: exercise,
            id: id,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL,
            exerciseCategoryCode: exerciseCategoryCode,
            exerciseCategoryName: exerciseCategoryName,
            exerciseMethodCode: exerciseMethodCode,
            exerciseMethodName: exerciseMethodName,
            exerciseMethodUsesSets: exerciseMethodUsesSets,
            exerciseMethodUsesReps: exerciseMethodUsesReps,
            exerciseMethodUsesSeconds: exerciseMethodUsesSeconds,
            exerciseMethodUsesWeight: exerciseMethodUsesWeight,
            exerciseMethodUsesRpe: exerciseMethodUsesRpe,
            focusAreaCode: focusAreaCode,
            focusAreaName: focusAreaName
        )
    }

    @Test func 빈_객체_JSON이면_디코딩_에러를_던진다() {
        // Given: 키가 하나도 없는 빈 객체 JSON
        let json = "{}"

        // When / Then: 필수 키가 모두 없으므로 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }

    @Test func 빈_문자열_JSON이면_디코딩_에러를_던진다() {
        // Given: 내용이 아예 없는 빈 문자열
        let json = ""

        // When / Then: 올바른 JSON이 아니므로 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }

    @Test func id가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: id가 빠진 JSON
        let json = """
            { 
                "categoryCode": "WARMUP",
                "methodCode": "REPS",
                "focusAreaCode": "GLUTE",
                "name": "힙 힌지 연습",
                "title": "힙 힌지 연습 (맨몸)",
                "summary": "힙 힌지 연습 (맨몸) 요약",
                "videoURL": "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }
    
    @Test func categoryCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: categoryCode가 빠진 JSON
        let json = """
            { 
                "id": 34,
                "methodCode": "REPS",
                "focusAreaCode": "GLUTE",
                "name": "힙 힌지 연습",
                "title": "힙 힌지 연습 (맨몸)",
                "summary": "힙 힌지 연습 (맨몸) 요약",
                "videoURL": "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }
    
    @Test func methodCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: methodCode가 빠진 JSON
        let json = """
            { 
                "id": 34,
                "categoryCode": "WARMUP",
                "focusAreaCode": "GLUTE",
                "name": "힙 힌지 연습",
                "title": "힙 힌지 연습 (맨몸)",
                "summary": "힙 힌지 연습 (맨몸) 요약",
                "videoURL": "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }
    
    @Test func focusAreaCode가_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: focusAreaCode가 빠진 JSON
        let json = """
            { 
                "id": 34,
                "categoryCode": "WARMUP",
                "methodCode": "REPS",
                "name": "힙 힌지 연습",
                "title": "힙 힌지 연습 (맨몸)",
                "summary": "힙 힌지 연습 (맨몸) 요약",
                "videoURL": "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }
    
    @Test func name이_없는_JSON이면_디코딩_에러를_던진다() {
        // Given: name이 빠진 JSON
        let json = """
            { 
                "id": 34,
                "categoryCode": "WARMUP",
                "methodCode": "REPS",
                "focusAreaCode": "GLUTE",
                "title": "힙 힌지 연습 (맨몸)",
                "summary": "힙 힌지 연습 (맨몸) 요약",
                "videoURL": "https://www.youtube.com/watch?v=JLBaBgDwjnQ"
            }
        """

        // When / Then: 디코딩 시 DecodingError
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        }
    }

    @Test func title과_summary와_videoURL_키가_없는_JSON도_디코딩한다() throws {
        // Given: title, summary, videoURL 키가 아예 없는 JSON
        let id                = 34
        let name              = "힙 힌지 연습"
        let title: String?    = nil
        let summary: String?  = nil
        let videoURL: String? = nil

        let exerciseCategoryCode = "WARMUP"
        let exerciseCategoryName = "워밍업"
        let exerciseCategories   = ExerciseCategory.makes(code: exerciseCategoryCode, name: exerciseCategoryName)

        let exerciseMethodCode        = "REPS"
        let exerciseMethodName        = "횟수형"
        let exerciseMethodUsesSets    = true
        let exerciseMethodUsesReps    = true
        let exerciseMethodUsesSeconds = false
        let exerciseMethodUsesWeight  = true
        let exerciseMethodUsesRpe     = false
        let exerciseMethods           = ExerciseMethod.makes(
            code       : exerciseMethodCode,
            name       : exerciseMethodName,
            usesSets   : exerciseMethodUsesSets,
            usesReps   : exerciseMethodUsesReps,
            usesSeconds: exerciseMethodUsesSeconds,
            usesWeight : exerciseMethodUsesWeight,
            usesRpe    : exerciseMethodUsesRpe
        )

        let focusAreaCode = "GLUTE"
        let focusAreaName = "둔근"
        let focusAreas    = FocusArea.makes(code: focusAreaCode, name: focusAreaName)

        let json = """
            {
                "id": \(id),
                "categoryCode": "\(exerciseCategoryCode)",
                "methodCode": "\(exerciseMethodCode)",
                "focusAreaCode": "\(focusAreaCode)",
                "name": "\(name)"
            }
        """

        // When:  디코딩 후 toDomain() 호출
        let exerciseDTO = try JSONDecoder().decode(ExerciseDTO.self, from: Data(json.utf8))
        let exercise    = try exerciseDTO.toDomain(
            exerciseCategories: exerciseCategories,
            exerciseMethods: exerciseMethods,
            focusAreas: focusAreas
        )

        // Then:  title, summary, videoURL이 모두 nil이다
        expectExercise(
            exercise: exercise,
            id: id,
            name: name,
            title: title,
            summary: summary,
            videoURL: videoURL,
            exerciseCategoryCode: exerciseCategoryCode,
            exerciseCategoryName: exerciseCategoryName,
            exerciseMethodCode: exerciseMethodCode,
            exerciseMethodName: exerciseMethodName,
            exerciseMethodUsesSets: exerciseMethodUsesSets,
            exerciseMethodUsesReps: exerciseMethodUsesReps,
            exerciseMethodUsesSeconds: exerciseMethodUsesSeconds,
            exerciseMethodUsesWeight: exerciseMethodUsesWeight,
            exerciseMethodUsesRpe: exerciseMethodUsesRpe,
            focusAreaCode: focusAreaCode,
            focusAreaName: focusAreaName
        )
    }
}
