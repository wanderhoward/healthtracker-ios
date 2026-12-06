//
//  FocusAreaDataLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/6/26.
//

import Foundation
import Testing
@testable import healthtracker

@Suite("FocusArea DataLoader Integration Test")
struct FocusAreaDataLoaderTests {

    @Test func 번들의_FocusAreas_json을_9개_읽는다() throws {
        // Given: 앱 번들(기본 번들)을 쓰는 로더
        let loader = FocusAreaDataLoader()

        // When:  focusAreas()
        let focusAreas = try loader.focusAreas()

        // Then:  9개를 읽고, 첫 항목은 ILIOPSOAS이다
        #expect(focusAreas.count == 9)
        #expect(focusAreas.first?.code == "ILIOPSOAS")
    }

    @Test func code는_중복되지_않는다() throws {
        // Given: 앱 번들의 로더
        let loader = FocusAreaDataLoader()

        // When:  focusAreas()
        let focusAreas = try loader.focusAreas()

        // Then:  code 개수와 중복을 뺀 개수가 같다
        let codes = focusAreas.map(\.code)
        #expect(Set(codes).count == codes.count)
    }

    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        // Given: JSON이 없는 빈 번들을 쓰는 로더
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = FocusAreaDataLoader(bundle: emptyBundle)

        // When / Then: ResourceDataError.fileNotFound("FocusAreas.json")
        #expect(throws: ResourceDataError.fileNotFound("FocusAreas.json")) {
            try loader.focusAreas()
        }
    }
}
