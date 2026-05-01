//
//  WishListView.swift
//  stylish
//
//  Created on 16/04/26.
//

import SwiftUI

struct WishListView: View {
  @State var searchCont = ""
  @StateObject var wishlistManager = WishlistManager.shared
  @Environment(\.dismiss) var dismiss

  var body: some View {
    VStack {
      // MARK: - APP Bar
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
        Image("homepagelogo").resizable().scaledToFill()
          .frame(width: 100, height: 30)
        Spacer()
        ZStack {
          Circle().frame(width: 40, height: 40)
          Image("userlogo").resizable().scaledToFit()
            .frame(width: 40, height: 40)
        }

      }

      Spacer().frame(height: 15)
      // MARK: - Heading Bar
      HStack {
        Text("\(wishlistManager.wishlistItems.count) Items").font(.title2)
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

      // MARK: - Product list view
      let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
      ]

      ScrollView(.vertical, showsIndicators: false) {
        LazyVGrid(columns: columns, spacing: 22) {
          ForEach(wishlistManager.wishlistItems) { product in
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
        }.frame(maxWidth: .infinity, alignment: .center)

      }

      Spacer()
    }
    .padding(.horizontal, 10)
    .navigationBarHidden(true)
  }
}

#Preview {
  WishListView()
}
