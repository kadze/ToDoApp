//
//  ContentView.swift
//  ToDoApp
//
//  Created by Andrii Shevtsov on 11/30/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = TodoViewModel()
    @State private var showAddView = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.items) { item in
                    HStack {
                        Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(item.isDone ? .green : .gray)
                            .onTapGesture {
                                vm.toggle(item)
                            }
                        Text(item.title)
                            .strikethrough(item.isDone)
                    }
                }
                .onDelete(perform: vm.delete)
            }
            .navigationTitle("To-Do List")
            .toolbar {
                Button {
                    showAddView.toggle()
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAddView) {
                AddTodoView(vm: vm)
            }
        }
    }
}

#Preview {
    ContentView()
}
