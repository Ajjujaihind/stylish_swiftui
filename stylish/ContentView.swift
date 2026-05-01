//
//  ContentView.swift
//  stylish
//
//  Created on 28/03/26.
//

import SwiftUI

struct ContentView: View {
  @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding: Bool = false
  @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
  @State private var isSplashFinished: Bool = false

  var body: some View {
    Group {
      if !isSplashFinished {
        Splash(isSplashFinished: $isSplashFinished)
      } else if !hasSeenOnboarding {
        OnBoard(hasSeenOnboarding: $hasSeenOnboarding)
      } else if !isLoggedIn {
        LoginView(isLoggedIn: $isLoggedIn)
      } else {
        MainHomeView()
      }
    }
    .animation(.easeInOut, value: isSplashFinished)
    .animation(.easeInOut, value: hasSeenOnboarding)
    .animation(.easeInOut, value: isLoggedIn)
  }
}

#Preview {
  ContentView()
}
