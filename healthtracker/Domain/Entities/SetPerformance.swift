//
//  SetPerformance.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/21/26.
//

struct SetPerformance {
    static let maxPainLevel = 10
    
    let reps: Int
    let weight: Double?
    let painLevel: Int?
    
    init(reps: Int, weight: Double?, painLevel: Int?) throws {
        self.reps = reps
        self.weight = weight
        self.painLevel = painLevel
        try validate()
    }
    
    private func validate() throws {
        if reps < 0 {
            throw ValidationError.negativeValue
        }
                
        if let weight, weight < 0 {
            throw ValidationError.negativeValue
        }
        
        guard let painLevel else { return }
        
        switch painLevel {
        case ..<0:
            throw ValidationError.negativeValue
        case let value where value > Self.maxPainLevel:
            throw ValidationError.tooHigh
        default:
            break
        }
    }
}
