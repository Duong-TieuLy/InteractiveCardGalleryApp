//
//  CategoryChip.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct CategoryChip: View {
    let category: ProductCategory
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: category.icon)
                .font(.caption)
            Text(category.rawValue)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .foregroundColor(isSelected ? .black : .white)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(isSelected ? Color.white : Color.white.opacity(0.1))
        .cornerRadius(20)
    }
}
