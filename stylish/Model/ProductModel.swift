//
//  ProductModel.swift
//  stylish
//
//  Created on 23/04/26.
//

import Foundation

struct Product: Identifiable, Codable {
  let id: String
  let name: String
  let description: String
  let category: Category
  let brand: String
  let variants: [ProductVariant]
  let defaultImages: [String]
  let rating: Double
}

enum Category: String, Codable, CaseIterable {
  case clothing, footwear, electronics, home, accessories

  var localImageName: String {
    switch self {
    case .clothing: return "clothes"
    case .footwear: return "footwear"
    case .electronics: return "electronics"
    case .home: return "home"
    case .accessories: return "accessories"
    }
  }
}
func formattedPrice(_ product: Product) -> String {
  let price = product.variants.first?.price ?? 0
  return "₹\(Int(price))"
}

func originalPrice(for product: Product) -> String {
  let base = product.variants.first?.price ?? 0
  return "₹\(Int(base * 1.2))"
}
struct ProductVariant: Identifiable, Codable {
  let id: String
  let size: String?
  let color: String

  let attributes: [String: String] = [:]

  let price: Double
  let stock: Int
  let images: [String]
}

extension ProductVariant {
  var isInStock: Bool { stock > 0 }
}
extension ProductVariant {
  var computedAttributes: [String: String] {
    var dict: [String: String] = ["color": color]
    if let size = size {
      dict["size"] = size
    }
    return dict
  }
}
let dummyProducts: [Product] = [

  Product(
    id: "p1",
    name: "Men's T-Shirt",
    description: "Comfortable cotton t-shirt",
    category: .clothing,
    brand: "Nike",
    variants: [
      ProductVariant(
        id: "v1",
        size: "S",
        color: "Red",
        price: 499,
        stock: 10,
        images: [
          "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v2",
        size: "M",
        color: "Blue",
        price: 549,
        stock: 8,
        images: [
          "https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80"],
    rating: 4.5
  ),

  // 👖 Clothing - Jeans
  Product(
    id: "p2",
    name: "Slim Fit Jeans",
    description: "Denim slim fit jeans",
    category: .clothing,
    brand: "Levis",
    variants: [
      ProductVariant(
        id: "v4",
        size: "30",
        color: "Blue",
        price: 1499,
        stock: 10,
        images: [
          "https://images.unsplash.com/photo-1604176354204-9268737828e4?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v5",
        size: "32",
        color: "Black",
        price: 1599,
        stock: 7,
        images: [
          "https://images.unsplash.com/photo-1604176354204-9268737828e4?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1604176354204-9268737828e4?w=500&q=80"],
    rating: 4.3
  ),

  // 👟 Footwear - Running Shoes
  Product(
    id: "p3",
    name: "Running Shoes",
    description: "Lightweight running shoes",
    category: .footwear,
    brand: "Adidas",
    variants: [
      ProductVariant(
        id: "v6",
        size: "42",
        color: "Red",
        price: 1999,
        stock: 8,
        images: [
          "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v7",
        size: "43",
        color: "White",
        price: 2099,
        stock: 5,
        images: [
          "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80"],
    rating: 4.7
  ),

  // 👠 Footwear - Heels
  Product(
    id: "p4",
    name: "Women Heels",
    description: "Stylish party heels",
    category: .footwear,
    brand: "Zara",
    variants: [
      ProductVariant(
        id: "v8",
        size: "37",
        color: "Black",
        price: 2499,
        stock: 4,
        images: [
          "https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v9",
        size: "38",
        color: "Beige",
        price: 2599,
        stock: 6,
        images: [
          "https://images.unsplash.com/photo-1581451559868-81206d28994a?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=500&q=80"],
    rating: 4.4
  ),

  // 📱 Electronics - Smartphone
  Product(
    id: "p5",
    name: "iPhone 14",
    description: "Apple smartphone",
    category: .electronics,
    brand: "Apple",
    variants: [
      ProductVariant(
        id: "v10",
        size: "128GB",
        color: "Black",
        price: 69999,
        stock: 10,
        images: [
          "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v11",
        size: "256GB",
        color: "Silver",
        price: 79999,
        stock: 7,
        images: [
          "https://images.unsplash.com/photo-1603791236021-39e2dc115a3c?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500&q=80"],
    rating: 4.8
  ),

  // 💻 Electronics - Laptop
  Product(
    id: "p6",
    name: "MacBook Air",
    description: "Lightweight laptop",
    category: .electronics,
    brand: "Apple",
    variants: [
      ProductVariant(
        id: "v12",
        size: "8GB/256GB",
        color: "Silver",
        price: 99999,
        stock: 5,
        images: [
          "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v13",
        size: "16GB/512GB",
        color: "Space Gray",
        price: 129999,
        stock: 3,
        images: [
          "https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500&q=80"],
    rating: 4.9
  ),

  // 🪑 Home - Chair
  Product(
    id: "p7",
    name: "Office Chair",
    description: "Ergonomic chair",
    category: .home,
    brand: "IKEA",
    variants: [
      ProductVariant(
        id: "v14",
        size: nil,
        color: "Black",
        price: 5999,
        stock: 10,
        images: [
          "https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v15",
        size: nil,
        color: "Grey",
        price: 5499,
        stock: 8,
        images: [
          "https://images.unsplash.com/photo-1580480055273-228ff5388ef8?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?w=500&q=80"],
    rating: 4.2
  ),

  // 🛏 Home - Bed
  Product(
    id: "p8",
    name: "Queen Size Bed",
    description: "Wooden bed frame",
    category: .home,
    brand: "Urban Ladder",
    variants: [
      ProductVariant(
        id: "v16",
        size: "Queen",
        color: "White",
        price: 15999,
        stock: 2,
        images: [
          "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v17",
        size: "King",
        color: "Brown",
        price: 19999,
        stock: 1,
        images: [
          "https://images.unsplash.com/photo-1540518614846-7eded433c457?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=500&q=80"],
    rating: 4.1
  ),

  // ⌚ Accessories - Watch
  Product(
    id: "p9",
    name: "Smart Watch",
    description: "Fitness smartwatch",
    category: .accessories,
    brand: "Noise",
    variants: [
      ProductVariant(
        id: "v18",
        size: nil,
        color: "Black",
        price: 2999,
        stock: 20,
        images: [
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v19",
        size: nil,
        color: "Silver",
        price: 3199,
        stock: 15,
        images: [
          "https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80"],
    rating: 4.3
  ),

  // 🎒 Accessories - Backpack
  Product(
    id: "p10",
    name: "Backpack",
    description: "Waterproof backpack",
    category: .accessories,
    brand: "Wildcraft",
    variants: [
      ProductVariant(
        id: "v20",
        size: "20L",
        color: "Orange",
        price: 1299,
        stock: 25,
        images: [
          "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80"
        ]
      ),
      ProductVariant(
        id: "v21",
        size: "30L",
        color: "Grey",
        price: 1499,
        stock: 18,
        images: [
          "https://images.unsplash.com/photo-1546938576-6e6a64f317cc?w=500&q=80"
        ]
      ),
    ],
    defaultImages: ["https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80"],
    rating: 4.4
  ),
]
