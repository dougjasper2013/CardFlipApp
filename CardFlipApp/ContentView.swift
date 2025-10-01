//
//  ContentView.swift
//  CardFlipApp
//
//  Created by Douglas Jasper on 2025-09-30.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Spacer()
            
            CardView(frontText: "🎴 Front", backText: "⭐ Back")
            
            Spacer()
            Text("Tap the card to flip")
                .font(.headline)
                .foregroundColor(.gray)
            
            Spacer()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

