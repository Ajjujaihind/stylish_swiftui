//
//  ProductDetailView.swift
//  stylish
//
//  Created on 23/04/26.
//

import SwiftUI

struct ProductDetailView: View {
  let product: Product
  @Environment(\.dismiss) var dismiss
  @StateObject var cartManager = CartManager.shared
  @StateObject var wishlistManager = WishlistManager.shared
  @State private var selectedVariant: ProductVariant?

  init(product: Product) {
    self.product = product
    self._selectedVariant = State(initialValue: product.variants.first)
  }

  var body: some View {
    VStack(spacing: 0) {
      // Header
      headerView

      ScrollView {
        VStack(alignment: .leading, spacing: 20) {
          // Image Section
          imageSection

          VStack(alignment: .leading, spacing: 16) {
            // Title and Brand
            VStack(alignment: .leading, spacing: 4) {
              Text(product.brand)
                .font(.subheadline)
                .foregroundColor(.gray)
              Text(product.name)
                .font(.title)
                .fontWeight(.bold)
            }

            // Rating
            HStack(spacing: 4) {
              ForEach(0..<5) { index in
                Image(systemName: index < Int(product.rating) ? "star.fill" : "star")
                  .foregroundColor(.yellow)
                  .font(.caption)
              }
              Text("\(product.rating, specifier: "%.1f")")
                .font(.caption)
                .fontWeight(.bold)
              Text("(2.5k reviews)")
                .font(.caption)
                .foregroundColor(.gray)
            }

            // Price
            HStack(alignment: .firstTextBaseline, spacing: 10) {
              Text("₹\(Int(selectedVariant?.price ?? 0))")
                .font(.title2)
                .fontWeight(.bold)
              Text("₹\(Int((selectedVariant?.price ?? 0) * 1.2))")
                .font(.subheadline)
                .foregroundColor(.gray)
                .strikethrough()
              Text("20% OFF")
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(.red)
            }

            // Description
            VStack(alignment: .leading, spacing: 8) {
              Text("Product Details")
                .font(.headline)
              Text(product.description)
                .font(.body)
                .foregroundColor(.black.opacity(0.8))
                .lineSpacing(4)
            }

            // Variants
            if !product.variants.isEmpty {
              VStack(alignment: .leading, spacing: 12) {
                Text("Select Variant")
                  .font(.headline)

                ScrollView(.horizontal, showsIndicators: false) {
                  HStack(spacing: 12) {
                    ForEach(product.variants) { variant in
                      variantChip(variant)
                    }
                  }
                }
              }
            }
          }
          .padding(.horizontal)
        }
      }

      // Bottom Bar
      bottomBar
    }
    .navigationBarHidden(true)
  }

  private var headerView: some View {
    HStack {
      Button(action: { dismiss() }) {
        Image(systemName: "chevron.left")
          .font(.title3)
          .padding(10)
          .background(Color.white)
          .clipShape(Circle())
          .shadow(radius: 2)
      }
      .foregroundColor(.black)

      Spacer()

      Button(action: { wishlistManager.toggleWishlist(product: product) }) {
        Image(systemName: wishlistManager.isInWishlist(product: product) ? "heart.fill" : "heart")
          .foregroundColor(wishlistManager.isInWishlist(product: product) ? .red : .black)
          .font(.title3)
          .padding(10)
          .background(Color.white)
          .clipShape(Circle())
          .shadow(radius: 2)
      }
    }
    .padding()
  }

  private var imageSection: some View {
    TabView {
      if let images = selectedVariant?.images, !images.isEmpty {
        ForEach(images, id: \.self) { img in
          AsyncImage(url: URL(string: img)) { image in
            image.resizable().scaledToFill()
          } placeholder: {
            Rectangle().fill(Color.gray.opacity(0.1))
              .overlay(Image(systemName: "photo").foregroundColor(.gray))
          }
        }
      } else {
        Rectangle().fill(Color.gray.opacity(0.1))
          .overlay(Image(systemName: "photo").foregroundColor(.gray))
      }
    }
    .frame(height: 350)
    .tabViewStyle(PageTabViewStyle())
  }

  private func variantChip(_ variant: ProductVariant) -> some View {
    Button(action: { selectedVariant = variant }) {
      VStack(spacing: 4) {
        if let size = variant.size {
          Text(size)
            .font(.system(size: 14, weight: .bold))
        }
        Text(variant.color)
          .font(.system(size: 10))
      }
      .frame(minWidth: 60)
      .padding(.vertical, 8)
      .padding(.horizontal, 12)
      .background(selectedVariant?.id == variant.id ? Color("primarycolor") : Color.white)
      .foregroundColor(selectedVariant?.id == variant.id ? .white : .black)
      .cornerRadius(10)
      .overlay(
        RoundedRectangle(cornerRadius: 10)
          .stroke(Color.gray.opacity(0.2), lineWidth: 1)
      )
    }
  }

  private var bottomBar: some View {
    HStack(spacing: 16) {
      VStack(alignment: .leading, spacing: 4) {
        Text("Total Price")
          .font(.caption)
          .foregroundColor(.gray)
        Text("₹\(Int(selectedVariant?.price ?? 0))")
          .font(.title3)
          .fontWeight(.bold)
      }

      Spacer()

      Button(action: {
        cartManager.addToCart(product: product)
        // Add a small feedback or navigate to cart
      }) {
        HStack {
          Image(systemName: "cart.badge.plus")
          Text("Add to Cart")
            .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 55)
        .background(Color("primarycolor"))
        .foregroundColor(.white)
        .cornerRadius(15)
      }
    }
    .padding()
    .background(Color.white)
    .shadow(color: Color.black.opacity(0.05), radius: 10, y: -5)
  }
}

#Preview {
  ProductDetailView(product: dummyProducts[0])
}
