//
//  QuotesViewModel.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import Foundation
import CoreData


class QuotesViewModel: ObservableObject {
    @Published var addQuote: Bool = false
    @Published var quote: String = ""
    @Published var author: String = ""
    @Published var quotes: [NSManagedObject] = []
    @Published var isEditing: Bool = false
    @Published var editingQuote: NSManagedObject? = nil
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
        fetchQuotes()
    }
    
    private func fetchQuotes() {
        let request: NSFetchRequest<NSManagedObject> = NSFetchRequest(entityName: "Quote");
        
        do {
            quotes = try context.fetch(request);
        } catch {
            print("Error fetching quotes");
        }
    }
    
    func addQuoteToDB() {
        if isEditing, let existingQuote = editingQuote {
            // Edit the quote
            existingQuote.setValue(self.quote, forKey: "quote")
            existingQuote.setValue(self.author, forKey: "author")
            self.isEditing = false
            self.editingQuote = nil
        } else {
            // Create a new Quote entity
            let newQuoteEntity = NSEntityDescription.entity(forEntityName: "Quote", in: context)!
            let newQuote = NSManagedObject(entity: newQuoteEntity, insertInto: context)
            
            // Set the values
            newQuote.setValue(self.quote, forKey: "quote")
            newQuote.setValue(self.author, forKey: "author")
        }
        // Save to database
        saveContext()
        DispatchQueue.main.async {
            self.fetchQuotes()
        }
    }
    
    func deleteQuote(at offsets: IndexSet) {
        for index in offsets {
            let quote = quotes[index]
            context.delete(quote);
        }
        
        saveContext()
    }
    
    func editQuote(quote: NSManagedObject) {
        self.editingQuote = quote
        self.isEditing = true
        
        self.quote = quote.value(forKey: "quote") as? String ?? ""
        self.author = quote.value(forKey: "quote") as? String ?? ""
        
        self.addQuote = true
    }
    
    func cancelEdit() {
        self.addQuote = false
        self.isEditing = false
        self.editingQuote = nil
        self.author = ""
        self.quote = ""
    }
    
    private func saveContext() {
        do {
            try context.save()
            print("✅ Quote saved successfully!")
            
            // Refresh the quotes list
            fetchQuotes()
            
            // Clear the form fields
            self.quote = ""
            self.author = ""
            
            // Hide the add quote view
            self.addQuote = false
        } catch {
            print("❌ Failed to save quote: \(error.localizedDescription)")
        }
    }
}
