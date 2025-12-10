//
//  CartView.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct CartView: View {
    @ObservedObject var viewModel: ProductGalleryViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                if viewModel.cartItems.isEmpty {
                    emptyCartView
                } else {
                    cartContent
                }
            }
            .navigationTitle("Shopping Cart")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
    
    private var emptyCartView: some View {
        VStack(spacing: 20) {
            Image(systemName: "cart")
                .font(.system(size: 80))
                .foregroundColor(.white.opacity(0.3))
            
            Text("Your cart is empty")
                .font(.title2)
                .foregroundColor(.white)
            
            Text("Add some products to get started")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.6))
        }
    }
    
    private var cartContent: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 15) {
                    ForEach(viewModel.cartItems) { item in
                        CartItemRow(item: item, viewModel: viewModel)
                    }
                }
                .padding()
            }
            
            checkoutSection
        }
    }
    
    private var checkoutSection: some View {
        VStack(spacing: 15) {
            Divider()
                .background(Color.white.opacity(0.2))
            
            HStack {
                Text("Total")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("$\(String(format: "%.2f", viewModel.cartTotal))")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            .padding(.horizontal)
            
            Button(action: {}) {
                Text("Checkout")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.7)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .foregroundColor(.white)
                    .cornerRadius(15)
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
        .background(Color.black.opacity(0.5))
    }
}
