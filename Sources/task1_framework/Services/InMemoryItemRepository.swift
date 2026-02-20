//
//  InMemoryItemRepository.swift
//  task1_framework
//
//  Created by Андрей Валянский on 19.02.2026.
//

import Foundation

struct InMemoryItemRepository: PRItemRepository {
    var storage: [Item] = []
    
    func getAll() async throws -> [Item] {
        return storage
    }
    
    func getById(_ id: UUID) async throws -> Item? {
        return storage.first(where: { $0.id == id })
    }
    
    mutating func create(newItem: Item) {
        storage.append(newItem)
    }
    
    mutating func create(title: String, message: String?, date: Date?) {
        let newItem = Item(title: title, message: message, date: date)
        storage.append(newItem)
    }
}
