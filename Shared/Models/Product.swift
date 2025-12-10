import SwiftUI

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    let color: Color
    let icon: String
    let features: [ProductFeature]
    let category: ProductCategory
    let rating: Double
    let reviewCount: Int
    
    var formattedPrice: String {
        "$\(String(format: "%.0f", price))"
    }
    
    static func == (lhs: Product, rhs: Product) -> Bool {
        lhs.id == rhs.id
    }
}

