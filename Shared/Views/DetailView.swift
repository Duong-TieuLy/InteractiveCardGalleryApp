import SwiftUI

struct DetailView: View {
    let product: Product
    let namespace: Namespace.ID
    let viewModel: ProductGalleryViewModel
    
    @State private var showContent = false
    @State private var dragOffset: CGSize = .zero
    @State private var showAddedToCart = false
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            detailContent
            closeButton
            
            if showAddedToCart {
                addedToCartBanner
            }
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeOut(duration: 0.3).delay(0.2)) {
                showContent = true
            }
        }
    }
    
    private var detailContent: some View {
        VStack(spacing: 0) {
            headerSection
            
            if showContent {
                contentSection
            }
            
            Spacer()
        }
        .background(Color.black.opacity(0.95))
        .cornerRadius(30)
        .offset(y: dragOffset.height)
        .gesture(dragGesture)
    }
    
    private var headerSection: some View {
        VStack(spacing: 20) {
            Image(systemName: product.icon)
                .font(.system(size: 100))
                .foregroundColor(.white)
                .matchedGeometryEffect(id: "icon-\(product.id)", in: namespace)
                .padding(.top, 60)
            
            VStack(spacing: 8) {
                Text(product.name)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .matchedGeometryEffect(id: "name-\(product.id)", in: namespace)
                
                HStack(spacing: 8) {
                    ForEach(0..<5) { index in
                        Image(systemName: index < Int(product.rating) ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .font(.caption)
                    }
                    Text("(\(product.reviewCount) reviews)")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Text(product.formattedPrice)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .matchedGeometryEffect(id: "price-\(product.id)", in: namespace)
            }
        }
        .frame(height: 320)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 0)
                .fill(
                    LinearGradient(
                        colors: [product.color, product.color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .matchedGeometryEffect(id: "background-\(product.id)", in: namespace)
        )
    }
    
    private var contentSection: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Product Details")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                
                ForEach(product.features) { feature in
                    FeatureRow(feature: feature)
                }
                
                actionButtons
            }
            .padding(25)
        }
        .transition(.asymmetric(
            insertion: .move(edge: .bottom).combined(with: .opacity),
            removal: .move(edge: .bottom).combined(with: .opacity)
        ))
    }
    
    private var actionButtons: some View {
        HStack(spacing: 15) {
            Button(action: {
                viewModel.addToCart(product)
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    showAddedToCart = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        showAddedToCart = false
                    }
                }
            }) {
                HStack {
                    Image(systemName: "cart.badge.plus")
                    Text("Add to Cart")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(product.color)
                .foregroundColor(.white)
                .cornerRadius(15)
            }
            
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    viewModel.toggleFavorite(product)
                }
            }) {
                Image(systemName: viewModel.isFavorite(product) ? "heart.fill" : "heart")
                    .font(.title2)
                    .foregroundColor(viewModel.isFavorite(product) ? .red : .white)
                    .frame(width: 50, height: 50)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(15)
            }
        }
        .padding(.top, 10)
    }
    
    private var closeButton: some View {
        Button(action: {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                viewModel.closeDetail()
            }
        }) {
            Image(systemName: "xmark.circle.fill")
                .font(.system(size: 32))
                .foregroundColor(.white.opacity(0.8))
                .padding(20)
        }
    }
    
    private var addedToCartBanner: some View {
        VStack {
            HStack {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                Text("Added to cart!")
                    .fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .padding()
            .background(Color.black.opacity(0.8))
            .cornerRadius(15)
            .padding(.top, 60)
            
            Spacer()
        }
        .transition(.move(edge: .top).combined(with: .opacity))
    }
    
    private var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                if value.translation.height > 0 {
                    dragOffset = value.translation
                }
            }
            .onEnded { value in
                if value.translation.height > 100 {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        viewModel.closeDetail()
                    }
                } else {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                        dragOffset = .zero
                    }
                }
            }
    }
}
