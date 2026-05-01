//
//  SavedAddressesView.swift
//  stylish
//
//  Created on 30/04/26.
//

import SwiftUI

struct SavedAddress: Identifiable {
  let id = UUID()
  let name: String
  let address: String
}

struct SavedAddressesView: View {
  @Environment(\.dismiss) var dismiss

  // Dummy address data
  @State private var addresses: [SavedAddress] = [
    SavedAddress(name: "Ajju Singh", address: "Sector 31, Faridabad, Haryana 121003"),
    SavedAddress(name: "Ritu Jadon", address: "sector 52 gurugram harayana"),
    SavedAddress(name: "Neetu Yadav", address: "Noida 62 metro station noida, uttar Pradesh"),
  ]

  var body: some View {
    VStack(spacing: 0) {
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
        Text("Saved Addresses")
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

      // MARK: - Address List
      ScrollView(.vertical, showsIndicators: false) {
        VStack(spacing: 16) {
          ForEach(addresses) { addr in
            AddressCardView(
              name: addr.name,
              address: addr.address
            ) {
              // Action for Change/Edit tapped
              print("Edit tapped for \(addr.name)")
            }
          }

          Button(action: {
            // Action to add new address
            print("Add New Address")
          }) {
            HStack {
              Image(systemName: "plus")
              Text("Add New Address")
            }
            .font(.headline)
            .foregroundColor(.primarycolor)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.primarycolor.opacity(0.1))
            .cornerRadius(12)
          }
          .padding(.top, 10)
        }
        .padding()
      }
    }
    .navigationBarHidden(true)
  }
}

#Preview {
  SavedAddressesView()
}
