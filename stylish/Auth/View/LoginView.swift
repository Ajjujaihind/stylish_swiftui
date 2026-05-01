import SwiftUI

struct LoginView: View {
   @StateObject var vm = AuthVieModel()
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        NavigationStack {
            VStack {
                
                // MARK: - Header
                VStack(alignment: .leading, spacing: 5) {
                    Text("Welcome")
                    Text("Back!")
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
                        
                        TextField("Enter Email", text: $vm.email)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                    }                    .padding()
                        .frame(height: 55)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    
                    HStack
                    {
                        Image(systemName: "ellipsis.rectangle")
                            .foregroundColor(.gray)
                        SecureField("Enter Password", text: $vm.password)
                    }
                    .padding()
                    .frame(height: 55)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    HStack
                    {
                        Spacer()
                        Button
                        {
                            
                            
                        } label: {
                            Text("Forget Password?").font(.caption)
                                .foregroundStyle(Color("primarycolor"))
                        }
                    }
                    Spacer().frame(height: 15)
                    // MARK: - Login Button
                    Button {
                        vm.login()
                        if vm.isLoggedIn {
                            isLoggedIn = true
                        }
                    } label: {
                        Text("Login")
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
                
                // MARK: - Divider Text
                Text("- OR Continue with -")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer().frame(height: 15)
                
                // MARK: - Social Login
                HStack(spacing: 20) {
                    SocialButtonView(imageString: "google")
                    SocialButtonView(systemImageString: "apple.logo")
                    SocialButtonView(imageString: "facebook")
                }
                
                Spacer().frame(height: 25)
                
                // MARK: - Sign Up
                HStack(spacing: 5) {
                    Text("Create An Account")
                    Text("Sign Up")
                        .underline()
                        .fontWeight(.semibold)
                        .foregroundColor(Color("primarycolor"))
                }
                .padding(.bottom, 20)
                Spacer()
            }.alert("Login Error", isPresented: Binding(
                get: { vm.errorMessage != nil },
                set: { _ in vm.errorMessage = nil }
            )) {
                Button("OK") {
                    vm.errorMessage = nil
                }
            } message: {
                Text(vm.errorMessage ?? "")
            }
           
        }
        
        
    }
    
}

#Preview {
    struct PreviewWrapper: View {
        @State var isLoggedIn = false
        var body: some View {
            LoginView(isLoggedIn: $isLoggedIn)
        }
    }
    return PreviewWrapper()
}
