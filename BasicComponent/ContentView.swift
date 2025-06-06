//
//  ContentView.swift
//  BasicComponent
//
//  Created by Odalmi Rafael Paulino Pena on 6/6/25.
//

import SwiftUI

struct ContentView: View {
    @State var count: Int = 0
    var body: some View {
        NavigationStack{
            VStack{
                 
                NavigationLink(destination: DetailView(message: "Message from the other link")){
                    
                    Label("More information", systemImage: "info.circle.fill")
                        .font(.body)
                        .padding(.vertical, 5)
                }
                NavigationLink(destination: CounterView()){
                    
                    Label("Go to Counter", systemImage: "gauge.with.dots.needle.bottom.0percent")
                        .font(.body)
                        .padding(.vertical, 5)
                }
              NavigationLink(destination: RegisterView()){
                Label("Go to Register", systemImage: "arrow.right.circle.fill")
              }
            }
        }
    }
}

#Preview {
    ContentView()
}
