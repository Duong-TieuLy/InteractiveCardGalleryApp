//
//  ProductCategory.swift
//  InteractiveCardGalleryApp (iOS)
//
//  Created by MacPro on 07/12/2025.
//

import SwiftUI

enum ProductCategory: String, CaseIterable, Identifiable {
    case all = "All"
    case phones = "Phones"
    case computers = "Computers"
    case audio = "Audio"
    case wearables = "Wearables"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .all: return "square.grid.2x2"
        case .phones: return "iphone"
        case .computers: return "laptopcomputer"
        case .audio: return "airpodspro"
        case .wearables: return "applewatch"
        }
    }
}
