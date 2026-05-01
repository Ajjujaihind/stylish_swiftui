//
//  CartManager.swift
//  stylish
//
//  Created on 23/04/26.
//

import Combine
import Foundation

class CartManager: ObservableObject {
  static let shared = CartManager()

  @Published var cartItems: [CartItem] = []
  @Published var orders: [Order] = []

  var totalPrice: Double {
    cartItems.reduce(0) { $0 + ($1.product.variants.first?.price ?? 0) * Double($1.quantity) }
  }

  var totalMRP: Double {
    cartItems.reduce(0) {
      $0 + (Double($1.product.variants.first?.price ?? 0) * 1.2) * Double($1.quantity)
    }
  }

  var totalDiscount: Double {
    totalMRP - totalPrice
  }

  func addToCart(product: Product) {
    if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
      cartItems[index].quantity += 1
    } else {
      cartItems.append(CartItem(product: product, quantity: 1))
    }
  }

  func removeFromCart(product: Product) {
    cartItems.removeAll { $0.product.id == product.id }
  }

  func updateQuantity(product: Product, quantity: Int) {
    if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
      if quantity > 0 {
        cartItems[index].quantity = quantity
      } else {
        cartItems.remove(at: index)
      }
    }
  }

  func placeOrder() {
    let newOrder = Order(
      id: UUID().uuidString.prefix(8).uppercased(),
      items: cartItems,
      totalAmount: totalPrice,
      status: "Complete",
      date: Date()
    )
    orders.append(newOrder)
    cartItems.removeAll()
  }
}

struct CartItem: Identifiable, Codable {
  var id: String { product.id }
  let product: Product
  var quantity: Int
}

struct Order: Identifiable, Codable {
  let id: String
  let items: [CartItem]
  let totalAmount: Double
  let status: String
  let date: Date
}
