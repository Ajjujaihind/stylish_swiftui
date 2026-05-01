import SwiftUI

struct SocialButtonView: View {
    
    var imageString: String = ""
    var systemImageString: String = ""
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color("primarycolor"), lineWidth: 2)
                .background(
                    Circle()
                        .fill(Color(red: 252/255, green: 243/255, blue: 246/255))
                )
                .frame(width: 60, height: 60)
            
            // Priority: Custom image → System image
            if !imageString.isEmpty {
                Image(imageString)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
            } else if !systemImageString.isEmpty {
                Image(systemName: systemImageString)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        SocialButtonView(imageString: "google")
        SocialButtonView(systemImageString: "applelogo")
    }
}
