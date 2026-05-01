//
//  ForgetPasswordView.swift
//  stylish
//
//  Created on 15/04/26.
//

import SwiftUI

struct ForgetPasswordView: View {
  @State private var email = ""
  var body: some View {
    NavigationStack {
      VStack {

        // MARK: - Header
        VStack(alignment: .leading, spacing: 5) {
          Text("Forgot")
          Text("PAssword?")
        }
        .font(.system(size: 34, weight: .bold))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal)
        .padding(.top, 40)

        Spacer().frame(height: 40)

        // MARK: - Input Fields
        VStack(spacing: 15) {

          HStack {
            Image(systemName: "envelope")
              .foregroundColor(.gray)

            TextField("Enter your email address", text: $email)
              .keyboardType(.emailAddress)
              .textInputAutocapitalization(.never)
          }.padding()
            .frame(height: 55)
            .background(Color(.systemGray6))
            .cornerRadius(10)

          Text("* We will send you a message to set or reset your new password").font(.caption)
            .foregroundStyle(.textgray)

          // MARK: - Login Button
          Button {

          } label: {
            Text("Submit")
              .fontWeight(.bold)
              .frame(maxWidth: .infinity)
              .frame(height: 55)
              .background(Color("primarycolor"))
              .foregroundColor(.white)
              .cornerRadius(12)
          }
          .padding(.top, 10)
        }
        .padding(.horizontal)

        Spacer().frame(height: 105)

        Spacer()
      }
    }

  }
}

#Preview {
  ForgetPasswordView()
}
