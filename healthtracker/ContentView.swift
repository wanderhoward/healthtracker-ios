//
//  ContentView.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/16/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        let record1 = SetRecord(weight: 68.5, painLevel: 3)
        let record2 = SetRecord(weight: nil, painLevel: nil)
        
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        
        Text(describe(weight: record1.weight, painLevel: record1.painLevel))
        Text(describe(weight: record2.weight, painLevel: record2.painLevel))
    }
}

#Preview {
    ContentView()
}
