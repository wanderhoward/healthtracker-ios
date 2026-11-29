//
//  CardPractice.swift
//  healthtracker
//
//  Created by wanderhoward on 11/29/26.
//

import SwiftUI

struct CardPractice: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "person.circle")
            
            VStack(alignment: .leading, spacing: 5) {
                Text("이름")
                    .font(.system(size: 14))
                    .foregroundStyle(.blue)
                Text("직함")
                    .font(.system(size: 13))
                    .foregroundStyle(.green)
                Text("이메일")
                    .font(.system(size: 12))
                    .foregroundStyle(.purple)
            }
        }
        .padding()
        .background(.gray.opacity(0.15))
        .cornerRadius(12)
    }
}

#Preview {
    CardPractice()
}
