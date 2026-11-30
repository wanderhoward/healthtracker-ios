//
//  RotationType+Display.swift
//  healthtracker
//
//  Created by wanderhoward on 11/30/26.
//

import Foundation

extension RotationType {
    var displayName: String {
        switch self {
        case .a:
            return "로테이션 A"
        case .b:
            return "로테이션 B"
        case .c:
            return "로테이션 C"
        }
    }
}
