//
//  AddQuotesView.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import SwiftUI

struct AddQuotesView: View {
    @ObservedObject var viewModel: QuotesViewModel
    
    var body: some View {
        VStack {
            TextField("Author", text: $viewModel.author)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)

            TextField("What's Your Quote", text: $viewModel.quote, axis: .vertical)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .lineLimit(3...5)
                .padding(.horizontal)
            
            HStack {
                Button {
                    viewModel.addQuoteToDB()
                } label: {
                    Text(viewModel.isEditing ? "Edit Quote" : "Add Quote")
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.blue)
                        .cornerRadius(8)
                }
                
//                Spacer()
                
                Button {
                    viewModel.addQuote = false;
                    viewModel.cancelEdit();
                } label: {
                    Text("Cancel")
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.red)
                        .cornerRadius(8)
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    AddQuotesView(viewModel: QuotesViewModel())
}
