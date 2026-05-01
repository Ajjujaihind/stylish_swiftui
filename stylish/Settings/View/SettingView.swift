//
//  SettingView.swift
//  stylish
//
//  Created on 23/04/26.
//

import SwiftUI

struct SettingView: View {

  var body: some View {
    NavigationView {
      List {

        // MARK: Profile Header
        VStack(spacing: 12) {
          HStack {
            Circle()
              .fill(.primarycolor.opacity(0.1))
              .frame(width: 60, height: 60)
              .overlay(
                Text("JW")
                  .font(.title2)
                  .fontWeight(.bold)
                  .foregroundColor(.primarycolor)
              )

            VStack(alignment: .leading, spacing: 4) {
              Text("John Wick")
                .font(.headline)
              Text("John46@gmail.com")
                .font(.subheadline)
                .foregroundColor(.textgray)
            }

            Spacer()

            Image(systemName: "pencil")
              .foregroundColor(.gray)
          }
          .padding()
          .background(Color(.systemGray6))
          .cornerRadius(12)
        }
        .listRowInsets(EdgeInsets())
        .listRowBackground(Color.clear)

        // MARK: My Orders
        Section(header: Text("My Orders")) {
          SettingsRow(icon: "cube.box", title: "Active Orders", subtitle: "Track your items")
          NavigationLink(destination: OrderHistoryView()) {
            SettingsRow(
              icon: "clock.arrow.circlepath", title: "Order History", subtitle: "View past orders")
          }
          .buttonStyle(PlainButtonStyle())
        }

        // MARK: Designs & Favorites
        Section(header: Text("Favorites")) {
          NavigationLink(destination: WishListView()) {
            SettingsRow(icon: "heart", title: "Wishlist", subtitle: "Saved products")
          }
          .buttonStyle(PlainButtonStyle())
        }

        // MARK: Account Settings
        Section(header: Text("Account Settings")) {
          NavigationLink(destination: SavedAddressesView()) {
            SettingsRow(icon: "mappin.and.ellipse", title: "Saved Addresses")
          }
          .buttonStyle(PlainButtonStyle())
          SettingsRow(icon: "creditcard", title: "Payment Methods")
          SettingsRow(icon: "bell", title: "Notifications")
          SettingsRow(icon: "questionmark.circle", title: "Help & Support")
        }

        // MARK: Logout
        HStack {
          Spacer()
          Text("Log Out")
            .foregroundColor(.red)
            .fontWeight(.medium)
          Spacer()
        }
        .padding()
        .listRowBackground(Color.clear)

      }
      .listStyle(InsetGroupedListStyle())
      .navigationTitle("Settings")
      .toolbar {
        ToolbarItem(placement: .navigationBarTrailing) {
          Image(systemName: "gearshape")
        }
      }
    }
  }
}

// MARK: Reusable Row
struct SettingsRow: View {
  var icon: String
  var title: String
  var subtitle: String? = nil

  var body: some View {
    HStack(spacing: 12) {
      ZStack {
        RoundedRectangle(cornerRadius: 10)
          .fill(Color(.systemGray6))
          .frame(width: 40, height: 40)

        Image(systemName: icon)
          .foregroundColor(.black)
      }

      VStack(alignment: .leading, spacing: 3) {
        Text(title)
          .font(.body)

        if let subtitle = subtitle {
          Text(subtitle)
            .font(.caption)
            .foregroundColor(.gray)
        }
      }

      Spacer()
    }
    .padding(.vertical, 6)
  }
}

#Preview {
  SettingView()
}
