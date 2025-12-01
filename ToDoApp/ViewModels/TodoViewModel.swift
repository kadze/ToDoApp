//
//  TodoViewModel.swift
//  ToDoApp
//
//  Created by Andrii Shevtsov on 11/30/25.
//

import Foundation
import Combine
import SwiftUI

class TodoViewModel: ObservableObject {
    @Published var items: [TodoItem] = [] {
        didSet { save() }
    }
    
    private let key = "todo_items"
    
    init() {
        load()
    }
    
    func add(title: String) {
        let new = TodoItem(title: title)
        items.append(new)
    }
    
    func toggle(_ item: TodoItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isDone.toggle()
        }
    }
    
    func delete(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
    
    private func save() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([TodoItem].self, from: data) {
            items = decoded
        }
    }
}
