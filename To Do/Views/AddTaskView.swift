//
//  SwiftUIView.swift
//  To Do
//
//  Created by  Виктория on 01.10.2025.
//

import SwiftUI
import SwiftData


struct AddTaskView: View {
    @EnvironmentObject var vm: ViewModel
    @Environment(\.modelContext) var context
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Task Title")
                .font(.system(size: 20, weight: .bold))
            TextField(text: $vm.title) {
                Text("Task Title...")
            }
            .padding(.leading, 20)
            .padding(.vertical, 10)
            .background(.primary.opacity(0.2))
            .clipShape(.capsule)
            .keyboardType(.default)
            Text("Urgency")
                .font(.system(size: 20, weight: .bold))
            Picker("Choose Urgency", selection: $vm.selectedUrgency) {
                ForEach(UrgencyLevel.allCases) { level in
                    Text(level.title).tag(level)
                }
            }
            Button {
                if !vm.title.isEmpty {
                    if let existingTask = vm.taskToEdit {
                        existingTask.title = vm.title
                        existingTask.urgencyLevel = vm.selectedUrgency
                    } else {
                        let task = TaskModel(id: UUID(), title: vm.title, urgencyLevel: vm.selectedUrgency, isDone: false)
                        context.insert(task)
                    }
                    vm.taskToEdit = nil
                    vm.title = ""
                    vm.selectedUrgency = .normal
                    vm.showAddTaskSheet = false
                }
            } label: {
                Text(vm.taskToEdit != nil ? "Update Task" : "Add Task")
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                    .background(Color.primary.opacity(0.2))
                    .clipShape(.capsule)
            }

            Spacer()
        }
        .tint(.primary)
        .padding()
        .padding(.top, 30)
        .onAppear {
            if vm.taskToEdit != nil {
                vm.title = vm.taskToEdit!.title
                vm.selectedUrgency = vm.taskToEdit!.urgencyLevel
            }
        }
    }
}

#Preview {
    AddTaskView()
        .environmentObject(ViewModel())
}
