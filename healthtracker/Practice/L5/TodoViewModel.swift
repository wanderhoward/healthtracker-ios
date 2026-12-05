//
//  TodoViewModel.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

import Observation

@Observable
final class TodoViewModel {
    var items: [String] = []
    var errorMessage: String?
    
    func add(_ title: String) {
        guard !title.isEmpty else {
            errorMessage = "제목을 입력하세요"
            return
        }
        errorMessage = nil
        items.append(title)
    }
}
