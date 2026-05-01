//
//  MainHomeView.swift
//  stylish
//
//  Created on 15/04/26.
//

import SwiftUI

struct MainHomeView: View {
  var body: some View {
    TabView {
      HomeView()
        .tabItem {
          Image(systemName: "house.fill")
          Text("Home")
        }

      NavigationStack {
        WishListView()
      }
      .tabItem {
        Image(systemName: "heart.fill")
        Text("Wishlist")
      }

      CartView()
        .tabItem {
          Image(systemName: "cart.fill")
          Text("Cart")
        }

      SettingView()
        .tabItem {
          Image(systemName: "gearshape.fill")
          Text("Settings")
        }
    }.ignoresSafeArea()
      .tint(Color("primarycolor")).navigationBarBackButtonHidden(true)
  }
}
#Preview {
  MainHomeView()
}
