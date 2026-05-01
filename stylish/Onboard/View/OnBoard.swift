//
//  OnBoard.swift
//  stylish
//
//  Created on 28/03/26.
//

import SwiftUI

struct OnBoard: View {
  @Binding var hasSeenOnboarding: Bool

  var body: some View {
    VStack {
      HStack {
        HStack(spacing: 0) {
          Text("1")
          Text("/2").foregroundStyle(Color("textgray"))

        }
        Spacer()
        Button(action: {
          hasSeenOnboarding = true
        }) {
          Text("Skip").font(.headline)
            .foregroundColor(.black)
        }
      }.padding(.horizontal, 10)
      Spacer()
      VStack {
        Image("onboard").resizable().scaledToFit()
          .frame(height: 300, )
        Text("Choose Products").font(.title).padding(.bottom, 1)

        Text(
          "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit."
        )
        .multilineTextAlignment(TextAlignment.center).font(.custom("", size: 17)).foregroundStyle(
          Color("textgray"))
      }
      Spacer()
      HStack {
        Text("Prev").foregroundStyle(Color("textgray"))

        Spacer()
        Button(action: {
          hasSeenOnboarding = true
        }) {
          Text("Next").foregroundStyle(Color("primarycolor"))
        }
      }.padding(.horizontal, 15)

    }
  }
}

#Preview {
  OnBoard(hasSeenOnboarding: .constant(false))
}
