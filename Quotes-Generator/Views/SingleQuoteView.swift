//
//  SingleQuoteView.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import SwiftUI
import CoreData

struct SingleQuoteView: View {
    let quote: NSManagedObject
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(quote.value(forKey: "quote") as? String ?? "No quote available")
                .font(.body)
                .multilineTextAlignment(.leading)
            
            HStack {
                Spacer()
                Text("- \(quote.value(forKey: "author") as? String ?? "Unknown")")
                    .font(.subheadline)
                    .foregroundStyle(.red)
            }
            Divider()
        }
        .padding()
    }
}

#Preview {
    // Create a preview context
    let context = PersistenceController.shared.container.viewContext
    let newQuoteEntity = NSEntityDescription.entity(forEntityName: "Quote", in: context)!
    let sampleQuote = NSManagedObject(entity: newQuoteEntity, insertInto: nil)
    sampleQuote.setValue("Two things are infinite: the universe and human stupidity; and I'm not sure about the universe.", forKey: "quote")
    sampleQuote.setValue("Albert Einstein", forKey: "author")
    
    return SingleQuoteView(quote: sampleQuote)
}
