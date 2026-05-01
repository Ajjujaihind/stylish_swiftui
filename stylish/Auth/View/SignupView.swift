//
//  SignupView.swift
//  stylish
//
//  Created on 31/03/26.
//

import SwiftUI

struct SignupView: View {
  @State private var email = ""
  @State private var password = ""

  var body: some View {
    // MARK: - Header
    VStack(alignment: .leading, spacing: 5) {
      Text("Create an ")
      Text("account")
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

        TextField("Enter Email", text: $email)
          .keyboardType(.emailAddress)
          .textInputAutocapitalization(.never)
      }.padding()
        .frame(height: 55)
        .background(Color(.systemGray6))
        .cornerRadius(10)

      HStack {
        Image(systemName: "ellipsis.rectangle")
          .foregroundColor(.gray)
        SecureField("Enter Password", text: $password)
      }
      .padding()
      .frame(height: 55)
      .background(Color(.systemGray6))
      .cornerRadius(10)

      HStack {
        Image(systemName: "ellipsis.rectangle")
          .foregroundColor(.gray)
        SecureField("Confirm Password", text: $password)
      }
      .padding()
      .frame(height: 55)
      .background(Color(.systemGray6))
      .cornerRadius(10)

      Text("By clicking the Register button, you agree to the public offer")
        .font(.subheadline)
        .foregroundStyle(Color("textgray"))
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)

      Spacer().frame(height: 15)
      // MARK: - Login Button
      Button {

      } label: {
        Text("Creeate Account")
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

    Spacer().frame(height: 60)

    // MARK: - Divider Text
    Text("- OR Continue with -")
      .font(.subheadline)
      .foregroundColor(.gray)

    Spacer().frame(height: 15)

    HStack(spacing: 20) {
      SocialButtonView(imageString: "google")
      SocialButtonView(systemImageString: "apple.logo")
      SocialButtonView(imageString: "facebook")
    }
    Spacer().frame(height: 35)

    // MARK: - Sign Up
    HStack(spacing: 5) {
      Text("I Already Have an Account")
      Text("Login")
        .underline()
        .fontWeight(.semibold)
        .foregroundColor(Color("primarycolor"))
    }
    .padding(.bottom, 20)
    Spacer()
  }

}

#Preview {
  SignupView()
}
