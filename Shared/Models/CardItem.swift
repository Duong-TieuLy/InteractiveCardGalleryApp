//
//  CardItem.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
    
    var totalPrice: Double {
        product.price * Double(quantity)
    }
}
