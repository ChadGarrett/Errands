//
//  File.swift
//  
//
//  Created by Chad Garrett on 2024/02/27.
//

import Foundation
import SwiftData

@Model
final class Errand {
    internal init(id: String, title: String, errandDescription: String, dueDate: Date, allDayEvent: Bool, completedDate: Date? = nil, priority: ErrandPriority, completed: Bool) {
        self.id = id
        self.title = title
        self.errandDescription = errandDescription
        self.dueDate = dueDate
        self.allDayEvent = allDayEvent
        self.completedDate = completedDate
        self.priority = priority
        self.completed = completed
    }
    
    let id: String
    var title: String
    var errandDescription: String
    var dueDate: Date
    var allDayEvent: Bool = true
    var completedDate: Date?
    var priority: ErrandPriority
    var completed: Bool
    
    static func `new`() -> Errand {
        return self.init(
            id: UUID().uuidString,
            title: "",
            errandDescription: "",
            dueDate: .now,
            allDayEvent: true,
            priority: .low,
            completed: false)
    }
    
    func toggleCompletion() {
        completed.toggle()
        if completed {
            completedDate = .now
        } else {
            completedDate = nil
        }
    }
}
