//
//  CartView.swift
//  stylish
//
//  Created on 18/04/26.
//

import SwiftUI

struct CartView: View {
  @Environment(\.dismiss) var dismiss
  @StateObject var cartManager = CartManager.shared
  @State private var showingOrderComplete = false

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        Button {
          dismiss()
        } label: {
          Image(systemName: "arrow.backward")
            .font(.title3)
        }
        .foregroundColor(.black)

        Spacer()
        Text("Cart").font(.title2).fontWeight(.bold)
        Spacer()
      }
      .padding()

      ScrollView(.vertical, showsIndicators: false) {
        VStack(spacing: 16) {
          AddressCardView(
            name: "Ajju Singh",
            address: "Sector 31, Faridabad, Haryana 121003"
          ) {
            print("Change tapped")
          }
          .padding(.horizontal)

          if cartManager.cartItems.isEmpty {
            VStack(spacing: 20) {
              Image(systemName: "cart.badge.minus")
                .font(.system(size: 60))
                .foregroundColor(.gray)
              Text("Your cart is empty")
                .font(.headline)
            }
            .padding(.top, 100)
          } else {
            ForEach(cartManager.cartItems) { item in
              ProductCardView(
                layout: .horizontal,
                imageName: item.product.defaultImages.first ?? "",
                title: item.product.name,
                description: item.product.description,
                price: "₹\(Int(item.product.variants.first?.price ?? 0))",
                originalPrice: originalPrice(for: item.product),
                discountText: "20% off",
                rating: Int(item.product.rating),
                reviewCount: 120
              )
            }
            .padding(.horizontal)

            priceSummarySection
          }
        }
        .padding(.vertical)
      }

      if !cartManager.cartItems.isEmpty {
        bottomBar
      }
    }
    .navigationBarBackButtonHidden(true)
    .overlay {
      if showingOrderComplete {
        orderCompleteOverlay
      }
    }
  }

  private var priceSummarySection: some View {
    VStack(spacing: 12) {
      summaryRow(title: "MRP", value: "₹\(Int(cartManager.totalMRP))")
      summaryRow(title: "Fees", value: "₹0")
      summaryRow(title: "Discount", value: "-₹\(Int(cartManager.totalDiscount))", color: .green)

      Divider()

      HStack {
        Text("Total Amount")
          .font(.headline)
        Spacer()
        Text("₹\(Int(cartManager.totalPrice))")
          .font(.headline)
      }

      HStack {
        Text("You'll save ₹\(Int(cartManager.totalDiscount)) on this order!")
          .font(.caption)
          .fontWeight(.medium)
          .foregroundColor(Color(red: 33 / 255, green: 102 / 255, blue: 42 / 255))
      }
      .padding(.vertical, 8)
      .padding(.horizontal, 16)
      .background(Color.green.opacity(0.1))
      .cornerRadius(8)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(16)
    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
    .padding(.horizontal)
  }

  private func summaryRow(title: String, value: String, color: Color = .black) -> some View {
    HStack {
      Text(title)
        .foregroundColor(.gray)
      Spacer()
      Text(value)
        .foregroundColor(color)
    }
  }

  private var bottomBar: some View {
    VStack {
      Divider()
      HStack(spacing: 20) {
        VStack(alignment: .leading, spacing: 4) {
          Text("₹\(Int(cartManager.totalMRP))")
            .font(.caption)
            .foregroundColor(.gray)
            .strikethrough()
          Text("₹\(Int(cartManager.totalPrice))")
            .font(.title2)
            .fontWeight(.bold)
        }

        Button {
          cartManager.placeOrder()
          withAnimation {
            showingOrderComplete = true
          }
        } label: {
          Text("Place Order")
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(Color("primarycolor"))
            .foregroundColor(.white)
            .cornerRadius(15)
        }
      }
      .padding()
    }
    .background(Color.white)
  }

  private var orderCompleteOverlay: some View {
    ZStack {
      Color.black.opacity(0.4)
        .ignoresSafeArea()

      VStack(spacing: 24) {
        Image(systemName: "checkmark.circle.fill")
          .font(.system(size: 80))
          .foregroundColor(.green)

        VStack(spacing: 8) {
          Text("Order Successful!")
            .font(.title2)
            .fontWeight(.bold)
          Text("Your order has been placed successfully.\nStatus: Complete")
            .multilineTextAlignment(.center)
            .foregroundColor(.gray)
        }

        Button {
          showingOrderComplete = false
          dismiss()
        } label: {
          Text("Back to Shopping")
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color("primarycolor"))
            .foregroundColor(.white)
            .cornerRadius(12)
        }
      }
      .padding(30)
      .background(Color.white)
      .cornerRadius(20)
      .padding(40)
    }
  }
}

#Preview {
  CartView()
}
