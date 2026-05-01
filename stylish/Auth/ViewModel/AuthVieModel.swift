//
//  AuthServices.swift
//  stylish
//
//  Created on 24/04/26.
//

import Combine
import Foundation

class AuthVieModel: ObservableObject {
  @Published var email = ""
  @Published var password = ""
  @Published var isLoggedIn = false
  @Published var errorMessage: String?

  func login() {

    let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
    let trimmedPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)

    if trimmedEmail.isEmpty {
      errorMessage = "Email cannot be empty"
      return
    }

    if trimmedPassword.isEmpty {
      errorMessage = "Password cannot be empty"
      return
    }

    // If both are filled
    errorMessage = nil
    isLoggedIn = true
  }
}
