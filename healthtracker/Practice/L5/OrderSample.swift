//
//  OrderSample.swift
//  healthtracker
//
//  Created by wanderhoward on 11/30/26.
//

import SwiftUI

struct QuantityRow: View {
    let title: String
    @Binding var quantity: Int
    
    var body: some View {
        Stepper("\(title): \(quantity)", value: $quantity, in: 0...20)
    }
}

struct ButtonRow: View {
    let MAX_COUNT = 100
    
    let title: String
    @Binding var quantity: Int
    
    var body: some View {
        VStack(spacing: 5) {
            Text("\(title) 최대 \(MAX_COUNT)")
         
            HStack(spacing: 10) {
                Button("-") {
                    if quantity > 0 {
                        quantity -= 1
                    }
                }
                
                Text("\(quantity)")
                
                Button("+") {
                    if quantity < MAX_COUNT {
                        quantity += 1
                    }
                }
            }
        }
    }
}

struct OrderSample: View {
    @State private var apples = 3
    @State private var bananas = 2
    
    var body: some View {
        VStack(spacing: 20) {
            VStack {
                QuantityRow(title: "사과", quantity: $apples)
                Text("현재 사과 \(apples)개")
            }
            .padding()
            
            VStack(spacing: 5) {
                ButtonRow(title: "바나나", quantity: $bananas)
                Text("현재 바나나 \(bananas)개")
            }
            .padding()
        }
        .padding()
    }
}

#Preview {
    OrderSample()
}
