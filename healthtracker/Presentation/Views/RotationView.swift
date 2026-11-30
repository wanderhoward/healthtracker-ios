//
//  RotationView.swift
//  healthtracker
//
//  Created by wanderhoward on 11/29/26.
//

import SwiftUI

struct RotationView: View {
    let rotation: RotationType
    
    var body: some View {
        VStack {
            Text(rotation.displayName).font(.title)
            
            List {
                ForEach(rotation.exercises, id: \.name) { exercise in
                    HStack(spacing: 10) {
                        Text(exercise.name)
                        
                        if let videoURL = exercise.videoURL {
                            Image(systemName: "play.circle")
                        }
                    }
                    
                }
            }
        }
    }
}

#Preview {
    RotationView(rotation: .a)
}
