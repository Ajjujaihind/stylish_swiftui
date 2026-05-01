//
//  HomeView.swift
//  stylish
//
//  Created on 15/04/26.
//

import SwiftUI

struct HomeView: View {
  @State var searchCont = ""
  @State var selectedCategory: Category? = nil

  var filteredProducts: [Product] {
    var products = dummyProducts

    if let category = selectedCategory {
      products = products.filter { $0.category == category }
    }

    if !searchCont.isEmpty {
      products = products.filter { product in
        product.name.localizedCaseInsensitiveContains(searchCont)
          || product.brand.localizedCaseInsensitiveContains(searchCont)
          || product.description.localizedCaseInsensitiveContains(searchCont)
      }
    }

    return products
  }

  var body: some View {
    NavigationStack {
      ScrollView {

        VStack {
          // MARK: - APP Bar
          HStack {
            //                Image(systemName: "square.grid.3x3.topmiddle.filled")
            //                    Spacer()
            Image("homepagelogo").resizable().scaledToFill()
              .frame(width: 100, height: 30)
            Spacer()

            NavigationLink(destination: WishListView()) {
              Image(systemName: "heart")
                .font(.title2)
                .foregroundColor(.black)
                .padding(.trailing, 8)
            }

            ZStack {
              Circle().frame(width: 40, height: 40)
              Image("userlogo").resizable().scaledToFit()
                .frame(width: 40, height: 40)
            }

          }

          Spacer().frame(height: 8)
          // MARK: - Search Bar
          HStack {
            Image(systemName: "magnifyingglass")
              .foregroundColor(.gray)

            TextField("Search any Product..", text: $searchCont)
              .keyboardType(.emailAddress)
              .textInputAutocapitalization(.never)
            Image(systemName: "waveform")
              .foregroundColor(.gray)
          }.padding()
            .frame(height: 55)
            .background(Color(.white))
            .cornerRadius(10).shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
          Spacer().frame(height: 15)
          // MARK: - Heading Bar
          HStack {
            Text("All Featured").font(.title2)
            Spacer()
            ZStack {
              RoundedRectangle(cornerRadius: 8)
                .fill(Color.white)
                .frame(width: 75, height: 32)

              HStack(spacing: 4) {
                Text("Sort")
                  .font(.system(size: 12, weight: .medium))

                Image(systemName: "arrow.up.arrow.down")
                  .font(.system(size: 10))
              }
              .foregroundColor(.black)
            }
            .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
            ZStack {
              RoundedRectangle(cornerRadius: 8)
                .fill(Color.white)
                .frame(width: 75, height: 32)

              HStack(spacing: 4) {
                Text("Filter")
                  .font(.system(size: 12, weight: .medium))

                Image(systemName: "line.3.horizontal.decrease")
                  .font(.system(size: 10))
              }
              .foregroundColor(.black)
            }
            .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)

          }
          Spacer().frame(height: 15)

          // MARK: - Category list bar
          ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
              ForEach(Category.allCases, id: \.self) { category in
                VStack(spacing: 6) {
                  Image(category.localImageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())
                    .overlay(
                      Circle()
                        .stroke(
                          selectedCategory == category ? Color.black : Color.clear, lineWidth: 2)
                    )

                  Text(category.rawValue.capitalized)
                    .font(
                      .system(size: 12, weight: selectedCategory == category ? .bold : .regular)
                    )
                    .foregroundColor(selectedCategory == category ? .black : .primary)
                }
                .onTapGesture {
                  if selectedCategory == category {
                    selectedCategory = nil
                  } else {
                    selectedCategory = category
                  }
                }
              }
            }
          }
          Spacer().frame(height: 10)
          // MARK: - Sale image slider
          TabView {
            ForEach(0...5, id: \.self) { index in
              Image("sale1")
                .resizable()
                .scaledToFill()
                .frame(height: 170)
                .frame(maxWidth: .infinity)
                .clipped()
            }
          }
          .frame(height: 200)
          .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
          Spacer().frame(height: 10)
          // MARK: - Product list view

          ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {

              ForEach(filteredProducts) { product in

                let basePrice = product.variants.first?.price ?? 0
                let priceText = "₹\(Int(basePrice))"
                let originalText = originalPrice(for: product)

                NavigationLink(destination: ProductDetailView(product: product)) {
                  ProductCardView(
                    imageName: product.defaultImages.first ?? "",
                    title: product.name,
                    description: product.description,
                    price: priceText,
                    originalPrice: originalText,
                    discountText: "20% off",
                    rating: Int(product.rating.rounded()),
                    reviewCount: Int.random(in: 50...500)
                  )
                }
                .buttonStyle(PlainButtonStyle())
              }
            }
            .padding(.horizontal)
          }

          Spacer()
        }.padding(.horizontal, 15)

      }.padding(0)
    }
  }
}

#Preview {
  HomeView()
}
