//
//  TodoView.swift
//  healthtracker
//
//  Created by wanderhoward on 12/4/26.
//

import SwiftUI

struct TodoView: View {
    @State private var viewModel = TodoViewModel()
    @State private var text = ""
    
    var body: some View {
        VStack(spacing: 12) {
            TextField("할 일", text: $text)
            Button("추가") {
                viewModel.add(text)
                text = ""
            }
            
            if let message = viewModel.errorMessage {
                Text(message).foregroundStyle(.red)
            }
            Text("할 일 \(viewModel.items.count)개")
        }
        .padding()
    }
}

#Preview {
    TodoView()
}
