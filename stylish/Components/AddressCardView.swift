//
//  AddressCardView.swift
//  stylish
//
//  Created on 18/04/26.
//

import SwiftUI

struct AddressCardView: View {

  var name: String
  var address: String
  var onChangeTap: () -> Void

  var body: some View {
    HStack(alignment: .top) {

      // Left Content
      VStack(alignment: .leading, spacing: 6) {

        HStack(spacing: 4) {
          Text("Delivery to")
            .font(.default).fontWeight(.semibold)
            .foregroundColor(.black).opacity(0.5)

          Text(name)
            .font(.headline)
            .foregroundColor(.primary)
        }

        Text(address)
          .font(.subheadline)
          .foregroundColor(.gray).opacity(0.8)
          .lineLimit(2)
      }

      Spacer()

      // Change Button
      Button(action: onChangeTap) {
        Text("Change")
          .font(.subheadline)
          .fontWeight(.semibold)
          .frame(width: 90, height: 36)
          .background(Color(.systemBackground))
          .foregroundColor(.primarycolor)
          .cornerRadius(10)

      }
    }
    .padding()
    .background(
      RoundedRectangle(cornerRadius: 16)
        .fill(Color(.systemBackground))
    )
    .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 3)
  }
}

#Preview {
  AddressCardView(
    name: "Ajju Singh",
    address: "Sector 31, Faridabad, Haryana 121003"
  ) {
    print("Change tapped")
  }

}
