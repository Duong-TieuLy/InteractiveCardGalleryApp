//
//  CardView.swift
//  InteractiveCardGalleryApp
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct CardView: View {
    let product: Product
    let namespace: Namespace.ID
    let isFavorite: Bool
    let onFavorite: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        VStack(spacing: 12) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: product.icon)
                    .font(.system(size: 50))
                    .foregroundColor(.white)
                    .matchedGeometryEffect(id: "icon-\(product.id)", in: namespace)
                
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        onFavorite()
                    }
                }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.title3)
                        .foregroundColor(isFavorite ? .red : .white)
                        .padding(8)
                        .background(Color.black.opacity(0.3))
                        .clipShape(Circle())
                }
                .scaleEffect(isFavorite ? 1.1 : 1.0)
            }
            .frame(maxWidth: .infinity)
            
            VStack(spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .matchedGeometryEffect(id: "name-\(product.id)", in: namespace)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption2)
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", product.rating))
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                
                Text(product.formattedPrice)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .matchedGeometryEffect(id: "price-\(product.id)", in: namespace)
            }
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [product.color, product.color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .matchedGeometryEffect(id: "background-\(product.id)", in: namespace)
        )
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .shadow(color: product.color.opacity(0.5), radius: isPressed ? 5 : 10, x: 0, y: isPressed ? 2 : 5)
        .gesture(pressGesture)
    }
    
    private var pressGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { _ in
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = true
                }
            }
            .onEnded { _ in
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
    }
}
