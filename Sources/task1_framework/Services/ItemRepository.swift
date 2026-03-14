//
//  ItemRepository.swift
//  task1_framework
//
//  Created by Андрей Валянский on 19.02.2026.
//

import Foundation

protocol PRItemRepository {
    func getAll() async throws -> [Item]
    func getById(_ id: UUID) async throws -> Item?
    func create(newItem: Item) async
    func create(title: String, message: String?, date: Date?) async
}
