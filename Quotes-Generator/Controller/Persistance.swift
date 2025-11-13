//
//  Persistance.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import Foundation
import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "Quotes")
        container.loadPersistentStores {_, err in
            if let err = err {
                fatalError("❌ Failed to load Core Data store: \(err.localizedDescription)")
            }
        }
    }
}
