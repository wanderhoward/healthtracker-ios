//
//  SetInputPractice.swift
//  healthtracker
//
//  Created by wanderhoward on 11/30/26.
//

import SwiftUI

struct RepsRow: View {
    @Binding var reps: Int
    
    var body: some View {
        HStack(spacing: 10) {
            Button("-") {
                if reps > 0 {
                    reps -= 1
                }
            }
            
            Text("\(reps)")
            
            Button("+") {
                reps += 1
            }
        }
    }
}

struct WeightRow: View {
    let WEIGHT = 2.5
    @Binding var weight: Double
    
    var body: some View {
        HStack(spacing: 10) {
            Button("-") {
                if weight > 0 {
                    weight -= WEIGHT
                }
            }
            
            Text("\(String(format: "%.1f", weight))")
            
            Button("+") {
                weight += WEIGHT
            }
        }
    }
}

struct SetInputPractice: View {
    @State private var reps = 0
    @State private var weight = 0.0
    
    var body: some View {
        
        VStack(spacing: 15) {
            RepsRow(reps: $reps)
            
            WeightRow(weight: $weight)
            
            Text("\(reps)회 x \(String(format: "%.1f", weight))kg")
            
            Button("초기화") {
                reps = 0
                weight = 0
            }
        }
        
    }
}

#Preview {
    SetInputPractice()
}
