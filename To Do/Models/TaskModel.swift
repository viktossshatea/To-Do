//
//  File.swift
//  To Do
//
//  Created by  Виктория on 01.10.2025.
//

import Foundation
import SwiftData

@Model class TaskModel {
    var id: UUID = UUID()
    var title: String
    var urgencyLevel: UrgencyLevel
    var isDone : Bool
    
    init(id: UUID, title: String, urgencyLevel: UrgencyLevel, isDone: Bool) {
        self.id = id
        self.title = title
        self.urgencyLevel = urgencyLevel
        self.isDone = isDone
    }
}

enum UrgencyLevel: CaseIterable, Identifiable, Codable {
    case urgent, normal, optional
    
    var id : Self { self }
    
    var title: String {
        switch self {
        case .urgent: return "Urgent"
        case .normal: return "Normal"
        case .optional: return "Optional"
        }
    }
}
