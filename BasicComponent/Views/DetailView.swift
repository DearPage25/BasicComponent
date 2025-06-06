//
//  DetailView.swift
//  BasicComponent
//
//  Created by Odalmi Rafael Paulino Pena on 6/6/25.
//

import SwiftUI

struct DetailView: View {
    let message: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Text("Hi from Detail View!")
                .font(.title)
                .padding()
            Text(message)
                .font(.headline)
                .padding(.bottom, 20)
            
            Button("Back") {
                dismiss()
            }
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}


