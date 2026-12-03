//
//  LikeButtonSample.swift
//  healthtracker
//
//  Created by wanderhoward on 11/30/26.
//

import SwiftUI

struct CounterPractice: View {
    private let MAX_COUNT = 100
    @State private var likeCount = 0
    
    var body: some View {
        VStack(spacing: 50) {
            HStack(spacing: 12) {
                Button("-") {
                    if likeCount > 0 {
                        likeCount -= 1
                    }
                }
                
                Text("\(likeCount)")
                
                Button("+") {
                    if (likeCount < MAX_COUNT) {
                        likeCount += 1
                    }
                }
            }
            
            Text("최대값 : \(MAX_COUNT)")
        }
    }
}

#Preview {
    CounterPractice()
}
