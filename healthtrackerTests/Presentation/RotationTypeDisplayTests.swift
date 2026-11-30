//
//  RotationTypeDisplayTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 11/29/26.
//

import Foundation
import Testing

@testable import healthtracker

@Test(arguments: [(RotationType.a, "로테이션 A"), (RotationType.b, "로테이션 B"), (RotationType.c, "로테이션 C")])
func 로테이션_표시_이름(rotation: RotationType, expected: String) {
    // Given: arguments로 받은 rotation(입력)과 expected(기대값)
    // When:  rotation의 표시 이름 프로퍼티를 읽는다
    // Then:  #expect로 읽은 값과 expected를 비교한다
    #expect(rotation.displayName == expected)
}
