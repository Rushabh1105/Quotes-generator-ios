//
//  HeaderView.swift
//  Quotes-Generator
//
//  Created by miniOrange Inc on 21/10/25.
//

import SwiftUI

struct HeaderView: View {
    let OnTap: () -> Void
    
    var body: some View {
        HStack {
            Text("Quotes")
                .font(.title)
                .bold()
                .foregroundStyle(.red)
            
            Spacer()
            
            Button {
                OnTap()
            } label: {
                Image(systemName: "plus.circle")
                    .font(.system(size: 25))
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.blue)
            }
                
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 70)
    }
}

#Preview {
    HeaderView(OnTap: {})
}
