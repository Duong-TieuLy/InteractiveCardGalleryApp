import SwiftUI

class ProductGalleryViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var selectedProduct: Product?
    @Published var showingDetail = false
    @Published var selectedCategory: ProductCategory = .all
    @Published var searchText = ""
    @Published var cartItems: [CartItem] = []
    @Published var showingCart = false
    @Published var favoriteProductIds: Set<UUID> = []
    @Published var sortOption: SortOption = .name
    @Published var showingFilter = false
    
    enum SortOption: String, CaseIterable {
        case name = "Name"
        case priceLow = "Price: Low to High"
        case priceHigh = "Price: High to Low"
        case rating = "Rating"
    }
    
    var filteredProducts: [Product] {
        var result = products
        
        // Filter by category
        if selectedCategory != .all {
            result = result.filter { $0.category == selectedCategory }
        }
        
        // Filter by search
        if !searchText.isEmpty {
            result = result.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Sort
        switch sortOption {
        case .name:
            result.sort { $0.name < $1.name }
        case .priceLow:
            result.sort { $0.price < $1.price }
        case .priceHigh:
            result.sort { $0.price > $1.price }
        case .rating:
            result.sort { $0.rating > $1.rating }
        }
        
        return result
    }
    
    var cartTotal: Double {
        cartItems.reduce(0) { $0 + $1.totalPrice }
    }
    
    var cartItemCount: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    init() {
        loadProducts()
    }
    
    private func loadProducts() {
        products = [
            Product(
                name: "iPhone 15 Pro",
                price: 999,
                color: .blue,
                icon: "iphone",
                features: [
                    ProductFeature(icon: "star.fill", title: "Premium Quality", description: "Crafted with titanium"),
                    ProductFeature(icon: "bolt.fill", title: "A17 Pro Chip", description: "Next-gen performance"),
                    ProductFeature(icon: "camera.fill", title: "Pro Camera", description: "48MP main camera"),
                    ProductFeature(icon: "leaf.fill", title: "Eco-Friendly", description: "Carbon neutral")
                ],
                category: .phones,
                rating: 4.8,
                reviewCount: 1250
            ),
            Product(
                name: "MacBook Pro",
                price: 2499,
                color: .purple,
                icon: "laptopcomputer",
                features: [
                    ProductFeature(icon: "star.fill", title: "M3 Pro Chip", description: "Revolutionary performance"),
                    ProductFeature(icon: "display", title: "Liquid Retina XDR", description: "Stunning display"),
                    ProductFeature(icon: "bolt.fill", title: "22-hour battery", description: "All-day power"),
                    ProductFeature(icon: "leaf.fill", title: "100% Recycled", description: "Aluminum body")
                ],
                category: .computers,
                rating: 4.9,
                reviewCount: 890
            ),
            Product(
                name: "AirPods Pro",
                price: 249,
                color: .orange,
                icon: "airpodspro",
                features: [
                    ProductFeature(icon: "waveform", title: "Active Noise Cancellation", description: "Immersive sound"),
                    ProductFeature(icon: "bolt.fill", title: "Spatial Audio", description: "3D sound experience"),
                    ProductFeature(icon: "heart.fill", title: "Adaptive EQ", description: "Personalized sound"),
                    ProductFeature(icon: "leaf.fill", title: "Sustainable", description: "Eco packaging")
                ],
                category: .audio,
                rating: 4.7,
                reviewCount: 2100
            ),
            Product(
                name: "Apple Watch Ultra",
                price: 799,
                color: .pink,
                icon: "applewatch",
                features: [
                    ProductFeature(icon: "sun.max.fill", title: "49mm Display", description: "Brightest screen"),
                    ProductFeature(icon: "bolt.fill", title: "S9 Chip", description: "Fast and efficient"),
                    ProductFeature(icon: "heart.fill", title: "Health Tracking", description: "Advanced sensors"),
                    ProductFeature(icon: "drop.fill", title: "100m Water Resistant", description: "Dive ready")
                ],
                category: .wearables,
                rating: 4.9,
                reviewCount: 650
            ),
            Product(
                name: "iPad Pro",
                price: 1099,
                color: .indigo,
                icon: "ipad",
                features: [
                    ProductFeature(icon: "sparkles", title: "M2 Chip", description: "Desktop-class performance"),
                    ProductFeature(icon: "pencil.tip", title: "Apple Pencil", description: "Precise input"),
                    ProductFeature(icon: "display", title: "Liquid Retina", description: "ProMotion 120Hz"),
                    ProductFeature(icon: "app.badge", title: "iPadOS", description: "Powerful multitasking")
                ],
                category: .computers,
                rating: 4.8,
                reviewCount: 720
            ),
            Product(
                name: "HomePod",
                price: 299,
                color: .cyan,
                icon: "homepod",
                features: [
                    ProductFeature(icon: "music.note", title: "Spatial Audio", description: "Room-filling sound"),
                    ProductFeature(icon: "mic.fill", title: "Siri Integration", description: "Voice control"),
                    ProductFeature(icon: "homekit", title: "Smart Home", description: "HomeKit hub"),
                    ProductFeature(icon: "speaker.wave.3.fill", title: "High Fidelity", description: "Premium audio")
                ],
                category: .audio,
                rating: 4.6,
                reviewCount: 430
            )
        ]
    }
    
    func selectProduct(_ product: Product) {
        selectedProduct = product
        showingDetail = true
    }
    
    func closeDetail() {
        showingDetail = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.selectedProduct = nil
        }
    }
    
    func addToCart(_ product: Product) {
        if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            cartItems[index].quantity += 1
        } else {
            cartItems.append(CartItem(product: product, quantity: 1))
        }
    }
    
    func removeFromCart(_ item: CartItem) {
        cartItems.removeAll { $0.id == item.id }
    }
    
    func updateQuantity(_ item: CartItem, quantity: Int) {
        if let index = cartItems.firstIndex(where: { $0.id == item.id }) {
            if quantity > 0 {
                cartItems[index].quantity = quantity
            } else {
                removeFromCart(item)
            }
        }
    }
    
    func toggleFavorite(_ product: Product) {
        if favoriteProductIds.contains(product.id) {
            favoriteProductIds.remove(product.id)
        } else {
            favoriteProductIds.insert(product.id)
        }
    }
    
    func isFavorite(_ product: Product) -> Bool {
        favoriteProductIds.contains(product.id)
    }
}
