//
//  GetStartedView.swift
//  stylish
//
//  Created on 15/04/26.
//

import SwiftUI

struct GetStartedView: View {
  var body: some View {
    ZStack {
      Image("splash").resizable().scaledToFill().ignoresSafeArea()

      VStack {
        Spacer()
        Text("You want \n Authentic, here \nyou go!").font(.system(size: 34, weight: .bold))
          .fontWeight(.bold).foregroundStyle(.white).multilineTextAlignment(.center)
        Text("Find it here, buy it now!").font(.caption).foregroundStyle(.white)
        // MARK: - Login Button
        Button {

        } label: {
          Text("Get Started")
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(Color("primarycolor"))
            .foregroundColor(.white)
            .cornerRadius(9)
        }
        .padding(.horizontal, 20)
        Spacer().frame(height: 40)
      }

    }
  }
}

#Preview {
  GetStartedView()
}
