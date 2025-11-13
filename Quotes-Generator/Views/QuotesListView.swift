//
//  QuotesListView.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import SwiftUI

struct QuotesListView: View {
    @ObservedObject var viewModel: QuotesViewModel
    
    var body: some View {
        List {
            ForEach(viewModel.quotes, id: \.self) { quote in
                SingleQuoteView(quote: quote)
                    .listRowSeparator(.hidden)
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            if let index = viewModel.quotes.firstIndex(of: quote) {
                                viewModel.deleteQuote(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                    .swipeActions(edge: .leading, allowsFullSwipe: true) {
                        Button {
                            viewModel.editQuote(quote: quote)
                        } label: {
                            Label("Edit", systemImage: "pencil");
                        }
                    }
            }
        }
        .listStyle(.plain)
    }
}

#Preview {
    QuotesListView(viewModel: QuotesViewModel())
}
