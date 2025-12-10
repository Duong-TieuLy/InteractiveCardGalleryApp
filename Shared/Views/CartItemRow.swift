//
//  CartItemRow.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct CartItemRow: View {
    let item: CartItem
    @ObservedObject var viewModel: ProductGalleryViewModel
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: item.product.icon)
                .font(.title)
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .background(
                    LinearGradient(
                        colors: [item.product.color, item.product.color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(item.product.name)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(item.product.formattedPrice)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 5) {
                HStack(spacing: 10) {
                    Button(action: {
                        viewModel.updateQuantity(item, quantity: item.quantity - 1)
                    }) {
                        Image(systemName: "minus.circle.fill")
                            .foregroundColor(.white.opacity(0.6))
                    }
                    
                    Text("\(item.quantity)")
                        .foregroundColor(.white)
                        .frame(width: 30)
                    
                    Button(action: {
                        viewModel.updateQuantity(item, quantity: item.quantity + 1)
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.white)
                    }
                }
                
                Text("$\(String(format: "%.2f", item.totalPrice))")
                    .font(.headline)
                    .foregroundColor(.white)
            }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(15)
    }
}
