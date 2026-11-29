//
//  SetRecord.swift
//  healthtracker
//
//  Created by Dongwook Park on 7/20/26.
//

import Foundation

struct SetRecord {
    let weight: Double?
    let painLevel: Int?
}

func describe(weight: Double?, painLevel: Int?) -> String {
    var result = ""
    
    if let weight {
        result += "\(String(format: "%.1f", weight))kg"
    } else {
        result += "미기록"
    }
    
    result += " / "
    if let painLevel {
        result += "\(painLevel)"
    } else {
        result += "미기록"
    }
    return result
}
