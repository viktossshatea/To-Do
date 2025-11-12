//
//  ContentView.swift
//  To Do
//
//  Created by  Виктория on 01.10.2025.
//

import SwiftUI
import SwiftData

struct TasksView: View {
    @EnvironmentObject var vm: ViewModel
    @Query var tasks: [TaskModel]
    @Environment(\.modelContext) var context
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(tasks) { task in
                    HStack {
                        Button {
                            task.isDone.toggle()
                        } label: {
                            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                        }
                        .buttonStyle(.plain)
                        Button {
                            vm.showAddTaskSheet = true
                            vm.taskToEdit = task
                        } label: {
                            HStack {
                                Text(task.title)
                                Spacer()
                                Text(task.urgencyLevel.title)
                                    .padding(.vertical, 5)
                                    .padding(.horizontal, 10)
                                    .background(vm.urgencyColor(task.urgencyLevel).opacity(0.2))
                                    .clipShape(.capsule)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .listRowSeparator(.hidden)
                }
                .onDelete { offsets in
                    vm.delete(from: tasks, offsets: offsets, context: context)
                }
            }
            .navigationTitle("Tasks")
            .toolbar{
                Button {
                    vm.showAddTaskSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .scrollContentBackground(.hidden)
        }
        .sheet(isPresented: $vm.showAddTaskSheet) {
            AddTaskView()
        }
    }
}

#Preview {
    TasksView()
        .environmentObject(ViewModel())
}
