//
//  CardView.swift
//  CardFlipApp
//
//  Created by Douglas Jasper on 2025-10-01.
//

import SwiftUI

struct CardView: View {
    let frontText: String
    let backText: String
    
    @State private var rotation = 0.0
    
    var body: some View {
        ZStack {
            if Int(rotation) % 360 < 90 || Int(rotation) % 360 > 270 {
                // Front side
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue)
                    .overlay(
                        Text(frontText)
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    )
            } else {
                // Back side
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.orange)
                    .overlay(
                        Text(backText)
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    )
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0)) // fixes mirrored text
            }
        }
        .frame(width: 300, height: 400)
        .rotation3DEffect(
            .degrees(rotation),
            axis: (x: 0, y: 1, z: 0),
            perspective: 0.7
        )
        .shadow(radius: 10)
        .onTapGesture {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.5)) {
                rotation += 180
                // keep rotation within 0...360 range for clean logic
                if rotation >= 360 { rotation -= 360 }
            }
        }
    }
}

struct CardView_Previews: PreviewProvider {
    static var previews: some View {
        CardView(frontText: "🎴 Front", backText: "⭐ Back")
    }
}
