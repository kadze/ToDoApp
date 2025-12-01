//
//  AddTodoView.swift
//  ToDoApp
//
//  Created by Andrii Shevtsov on 11/30/25.
//

import SwiftUI

struct AddTodoView: View {
    @ObservedObject var vm: TodoViewModel
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    
    var body: some View {
        NavigationView {
            Form {
                TextField("Task name", text: $title)
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        guard !title.isEmpty else { return }
                        vm.add(title: title)
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
