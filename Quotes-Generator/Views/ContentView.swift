//
//  ContentView.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = QuotesViewModel()
    
    var body: some View {
        // Header
        HeaderView(OnTap: {
            viewModel.addQuote = true;
        })
        // Add New Quote
        if(viewModel.addQuote) {
            AddQuotesView(viewModel: viewModel)
        }
        // Quotes Table View
        QuotesListView(viewModel: viewModel)
        Spacer()
    }
}

#Preview {
    ContentView()
}
