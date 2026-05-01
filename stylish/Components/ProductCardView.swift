//
//  ProductCardView.swift
//  stylish
//
//  Created on 16/04/26.
//
import SwiftUI

// MARK: - Layout Enum
enum ProductCardLayout {
  case vertical
  case horizontal
}

// MARK: - Product Card View
struct ProductCardView: View {

  var layout: ProductCardLayout = .vertical

  var imageName: String
  var title: String
  var description: String
  var price: String
  var originalPrice: String
  var discountText: String
  var rating: Int
  var reviewCount: Int

  var body: some View {
    Group {
      if layout == .vertical {
        verticalView
      } else {
        horizontalView
      }
    }
  }
}

// MARK: - Vertical Layout
extension ProductCardView {

  private var verticalView: some View {
    VStack(alignment: .leading, spacing: 0) {

      productImage.scaledToFill()
        .frame(height: 150)
      Spacer().frame(height: 10)
      productDetails
        .padding(10)
    }
    .frame(width: 179)
    .background(Color.white)
    .cornerRadius(12)
    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 3)
  }
}

// MARK: - Horizontal Layout
extension ProductCardView {

  private var horizontalView: some View {
    HStack(alignment: .top, spacing: 12) {

      productImage
        .frame(width: 120, height: 120)
        .cornerRadius(10)

      productDetails
    }
    .padding()
    .background(Color.white)
    .cornerRadius(12)
    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 3)
  }
}

// MARK: - Reusable Subviews
extension ProductCardView {

  @ViewBuilder
  private var productImage: some View {
    ZStack {
      Rectangle()
        .fill(Color.gray.opacity(0.2))

      if imageName.hasPrefix("http"), let url = URL(string: imageName) {
        AsyncImage(url: url) { phase in
          switch phase {
          case .empty:
            ProgressView()
          case .success(let image):
            image.resizable()
          case .failure:
            Image(systemName: "photo").foregroundColor(.gray)
          @unknown default:
            EmptyView()
          }
        }
      } else {
        Image(imageName)
          .resizable()
      }
    }
  }

  private var productDetails: some View {
    VStack(alignment: .leading, spacing: 6) {

      Text(title)
        .font(.headline)
        .lineLimit(1)

      Text(description)
        .font(.footnote)
        .foregroundColor(.black.opacity(0.7))
        .lineLimit(1)

      Text(price)
        .font(.headline)

      HStack(spacing: 6) {
        Text(originalPrice)
          .foregroundColor(.black.opacity(0.5))
          .strikethrough()

        Text(discountText)
          .foregroundColor(.red)
      }

      HStack(spacing: 3) {
        ForEach(0..<5) { index in
          Image(systemName: index < rating ? "star.fill" : "star")
            .foregroundColor(index < rating ? .yellow : .gray)
            .font(.caption)
        }

        Text("(\(reviewCount))")
          .font(.caption)
          .foregroundColor(.gray)
      }
    }
  }
}

// MARK: - Preview
#Preview {
  VStack(spacing: 20) {

    // Vertical Card
    ProductCardView(
      layout: .vertical,
      imageName: "product",
      title: "Women Printed Kurta",
      description: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "₹1500",
      originalPrice: "₹2499",
      discountText: "40% off",
      rating: 4,
      reviewCount: 120
    )

    // Horizontal Card
    ProductCardView(
      layout: .horizontal,
      imageName: "product",
      title: "Women Printed Kurta",
      description: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "₹1500",
      originalPrice: "₹2499",
      discountText: "40% off",
      rating: 4,
      reviewCount: 120
    )
  }
  .padding()
  .background(Color.gray.opacity(0.1))
}
