//
//  WishlistManager.swift
//  stylish
//
//  Created on 28/04/26.
//

import Combine
import Foundation

class WishlistManager: ObservableObject {
  static let shared = WishlistManager()

  @Published var wishlistItems: [Product] = []

  func toggleWishlist(product: Product) {
    if let index = wishlistItems.firstIndex(where: { $0.id == product.id }) {
      wishlistItems.remove(at: index)
    } else {
      wishlistItems.append(product)
    }
  }

  func isInWishlist(product: Product) -> Bool {
    return wishlistItems.contains(where: { $0.id == product.id })
  }
}
