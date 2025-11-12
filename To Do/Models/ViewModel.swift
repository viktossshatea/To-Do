//
//  File.swift
//  To Do
//
//  Created by  Виктория on 01.10.2025.
//

import Foundation
import Combine
import SwiftUI
import SwiftData

class ViewModel: ObservableObject {
    @Published var showAddTaskSheet = false
    @Published var title = ""
    @Published var selectedUrgency: UrgencyLevel = .normal
    @Published var taskToEdit: TaskModel?
    
    func delete(from tasks: [TaskModel], offsets: IndexSet, context: ModelContext) {
        for index in offsets {
            let taskToDelete = tasks[index]
            context.delete(taskToDelete)
            try? context.save()
        }
    }
    
    func urgencyColor(_ urgency: UrgencyLevel) -> Color {
        switch urgency {
        case .urgent: return .red
        case .normal: return .green
        case .optional: return .blue
        }
    }
}
