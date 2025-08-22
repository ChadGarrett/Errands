//
//  File.swift
//  
//
//  Created by Chad Garrett on 2024/02/27.
//

import Foundation
import SwiftUI

enum ErrandPriority: String, Codable, CaseIterable {
    case none, low, medium, high
    
    var systemImage: String {
        return switch self {
        case .none: "gauge.with.dots.needle.0percent"
        case .low: "gauge.with.dots.needle.33percent"
        case .medium: "gauge.with.dots.needle.67percent"
        case .high: "gauge.open.with.lines.needle.84percent.exclamation"
        }
    }
    
    var color: Color {
        return switch self {
        case .none: Color.black
        case .low: Color.green
        case .medium: Color.orange
        case .high: Color.red
        }
    }
}
