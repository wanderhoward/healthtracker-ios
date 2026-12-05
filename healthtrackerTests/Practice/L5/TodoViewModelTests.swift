//
//  TodoViewModelTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/4/26.
//

import Testing
@testable import healthtracker

@MainActor
struct TodoViewModelTests {

    @Test func 빈_제목은_에러_메시지를_남긴다() {
        let viewModel = TodoViewModel()
        
        viewModel.add("")
        
        #expect(viewModel.errorMessage == "제목을 입력하세요")
        #expect(viewModel.items.isEmpty)
    }
    
    @Test func 정상_제목은_목록에_추가된다() {
        let viewModel = TodoViewModel()
        
        viewModel.add("스쿼트")
        
        #expect(viewModel.items == ["스쿼트"])
        #expect(viewModel.errorMessage == nil)
    }

}
