import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ProductGalleryViewModel()
    @Namespace private var animation
    @State private var showingMenu = false
    
    var body: some View {
        ZStack {
            backgroundView
            
            if !viewModel.showingDetail {
                VStack(spacing: 0) {
                    headerView
                    searchBar
                    categoryFilter
                    gridView
                }
            } else if let product = viewModel.selectedProduct {
                DetailView(
                    product: product,
                    namespace: animation,
                    viewModel: viewModel
                )
            }
            
            // Cart Button
            if !viewModel.showingDetail && !viewModel.showingCart {
                cartButton
            }
        }
        .sheet(isPresented: $viewModel.showingCart) {
            CartView(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.showingFilter) {
            FilterView(viewModel: viewModel)
        }
    }
    
    private var backgroundView: some View {
        LinearGradient(
            colors: [Color.black, Color.gray.opacity(0.8)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Product Gallery")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("\(viewModel.filteredProducts.count) products")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Spacer()
            
            Button(action: { viewModel.showingFilter = true }) {
                Image(systemName: "slider.horizontal.3")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
        }
        .padding()
        .padding(.top, 40)
    }
    
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.6))
            
            TextField("Search products...", text: $viewModel.searchText)
                .foregroundColor(.white)
                .autocapitalization(.none)
            
            if !viewModel.searchText.isEmpty {
                Button(action: { viewModel.searchText = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.white.opacity(0.6))
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.1))
        .cornerRadius(15)
        .padding(.horizontal)
    }
    
    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(ProductCategory.allCases) { category in
                    CategoryChip(
                        category: category,
                        isSelected: viewModel.selectedCategory == category
                    )
                    .onTapGesture {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            viewModel.selectedCategory = category
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 10)
    }
    
    private var gridView: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 20),
                GridItem(.flexible(), spacing: 20)
            ], spacing: 20) {
                ForEach(viewModel.filteredProducts) { product in
                    CardView(
                        product: product,
                        namespace: animation,
                        isFavorite: viewModel.isFavorite(product),
                        onFavorite: { viewModel.toggleFavorite(product) }
                    )
                    .onTapGesture {
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                            viewModel.selectProduct(product)
                        }
                    }
                }
            }
            .padding()
            .padding(.bottom, 80)
        }
    }
    
    private var cartButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: { viewModel.showingCart = true }) {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "cart.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 60, height: 60)
                            .background(
                                LinearGradient(
                                    colors: [Color.blue, Color.blue.opacity(0.7)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(Circle())
                            .shadow(color: .blue.opacity(0.5), radius: 10, x: 0, y: 5)
                        
                        if viewModel.cartItemCount > 0 {
                            Text("\(viewModel.cartItemCount)")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(width: 20, height: 20)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 5, y: -5)
                        }
                    }
                }
                .padding()
            }
        }
    }
}
