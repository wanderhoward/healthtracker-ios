//
//  RotationType+SeedData.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/21/26.
//

extension RotationType {
    var exercises: [ExerciseDefinition] {
        switch self {
            case .a:
                return [
                    ExerciseDefinition(name: "데드버그", videoURL: "https://www.youtube.com/watch?v=bxn9FBrt4-A"),
                    ExerciseDefinition(name: "버드독", videoURL: "https://www.youtube.com/watch?v=ZdAHe9_HeEw"),
                    ExerciseDefinition(name: "글루트 브릿지", videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8")
                ]
            case .b:
                return [
                    ExerciseDefinition(name: "시티드 케이블 로우", videoURL: "https://www.youtube.com/watch?v=EU7bOadUsNI"),
                    ExerciseDefinition(name: "랫풀다운(뉴트럴 그립)", videoURL: "https://www.youtube.com/watch?v=ywhh5jbw1PI"),
                    ExerciseDefinition(name: "페이스풀", videoURL: "https://www.youtube.com/watch?v=eTCBSFlCJ_s")
                ]
            case .c:
                return [
                    ExerciseDefinition(name: "레그프레스(제한 ROM)", videoURL: "https://www.youtube.com/watch?v=8nm863C0c60"),
                    ExerciseDefinition(name: "고블릿 스쿼트(맨몸, 얕은 ROM)", videoURL: "https://www.youtube.com/watch?v=nfX7IFK9UNI"),
                    ExerciseDefinition(name: "글루트 브릿지", videoURL: "https://www.youtube.com/watch?v=wPM8icPu6H8")
                ]
        }
    }
}
