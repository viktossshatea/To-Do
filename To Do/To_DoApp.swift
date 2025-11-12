//
//  To_DoApp.swift
//  To Do
//
//  Created by  Виктория on 01.10.2025.
//

import SwiftUI
import SwiftData

@main
struct To_DoApp: App {
    var body: some Scene {
        WindowGroup {
            TasksView()
                .modelContainer(for: [TaskModel.self])
                .environmentObject(ViewModel())
        }
    }
}
