//
//  OrderHistoryView.swift
//  stylish
//
//  Created on 30/04/26.
//

import SwiftUI

struct OrderHistoryView: View {
  @StateObject var cartManager = CartManager.shared
  @Environment(\.dismiss) var dismiss

  var body: some View {
    VStack(spacing: 0) {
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
        Text("Order History")
          .font(.title2)
          .fontWeight(.bold)
        Spacer()

        // Invisible button to balance the HStack
        Image(systemName: "chevron.left")
          .font(.title3)
          .padding(10)
          .opacity(0)
      }
      .padding()

      if cartManager.orders.isEmpty {
        Spacer()
        Image(systemName: "doc.text.magnifyingglass")
          .font(.system(size: 60))
          .foregroundColor(.gray)
        Text("No orders yet")
          .font(.headline)
          .padding(.top, 10)
        Spacer()
      } else {
        List(cartManager.orders) { order in
          VStack(alignment: .leading, spacing: 8) {
            HStack {
              Text("Order #\(order.id)")
                .font(.headline)
              Spacer()
              Text(order.status)
                .font(.subheadline)
                .foregroundColor(.green)
            }

            Text(order.date, style: .date)
              .font(.caption)
              .foregroundColor(.gray)

            Text("Items: \(order.items.count)")
              .font(.subheadline)

            HStack {
              Text("Total Amount:")
              Spacer()
              Text("₹\(Int(order.totalAmount))")
                .fontWeight(.bold)
            }
          }
          .padding(.vertical, 8)
        }
        .listStyle(PlainListStyle())
      }
    }
    .navigationBarHidden(true)
  }
}

#Preview {
  OrderHistoryView()
}
