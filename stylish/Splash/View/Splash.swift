//
//  Splash.swift
//  stylish
//

import SwiftUI

struct Splash: View {
    @Binding var isSplashFinished: Bool
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            Image("logo")
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        withAnimation {
                            isSplashFinished = true
                        }
                    }
                }
        }
    }
}

#Preview {
    Splash(isSplashFinished: .constant(false))
}
