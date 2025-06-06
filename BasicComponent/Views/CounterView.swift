//
//  Counter.swift
//  BasicComponent
//
//  Created by Odalmi Rafael Paulino Pena on 6/6/25.
//

import SwiftUI

struct CounterView: View {
    @State var count: Int = 0
    var body: some View {
        VStack {
            Text("Current Value: \(count)")
                .font(.largeTitle)
                .padding()
            HStack(spacing: 20){
                Button {
                    count -= 1
                } label:{
                    Label("Decrease", systemImage: "minus.circle.fill")
                        .foregroundStyle(.red)
                }
                Button {
                    count += 1
                } label:{
                    Label("Increment", systemImage: "plus.circle.fill")
                        .foregroundStyle(.green)
                }
            }
            .padding(.bottom, 50)
           
        }
        .navigationTitle("Counter")
    }
       
  
}


