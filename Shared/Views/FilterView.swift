//
//  FilterView.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct FilterView: View {
    @ObservedObject var viewModel: ProductGalleryViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 25) {
                    Text("Sort By")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    ForEach(ProductGalleryViewModel.SortOption.allCases, id: \.self) { option in
                        Button(action: {
                            viewModel.sortOption = option
                        }) {
                            HStack {
                                Text(option.rawValue)
                                    .foregroundColor(.white)
                                
                                Spacer()
                                
                                if viewModel.sortOption == option {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(12)
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Filter & Sort")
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
}
