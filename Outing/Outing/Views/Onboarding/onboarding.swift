import SwiftUI

struct OnboardingSlide: Identifiable {
    let id = UUID()
    let imageName: String
    let highlightedWord: String
    let subtitle: String
}

struct onbording: View {
    @State private var currentPage = 0
    
    // Coral/orange accent color
    private let accentCoral = Color(red: 1.0, green: 0.43, blue: 0.31)
    
    private let slides: [OnboardingSlide] = [
        OnboardingSlide(
            imageName: "onboarding_bg_1",
            highlightedWord: "People",
            subtitle: "Closer to the people\nwho matter!"
        ),
        OnboardingSlide(
            imageName: "onboarding_bg_2",
            highlightedWord: "Places",
            subtitle: "Know who's nearby and\nwhat's around you!"
        ),
        OnboardingSlide(
            imageName: "onboarding_bg_3",
            highlightedWord: "Memories",
            subtitle: "Moments you'll want\nto remember!"
        )
    ]
    
    var body: some View {
        ZStack {
            // Base dark background
            Color(red: 0.06, green: 0.06, blue: 0.06)
                .ignoresSafeArea()
            
            // Swipeable Background Images
            TabView(selection: $currentPage) {
                ForEach(Array(slides.enumerated()), id: \.offset) { index, slide in
                    ZStack {
                        Image(slide.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .clipped()
                            .ignoresSafeArea()
                        
                        // Bottom dark gradient fade so text & buttons always stay legible
                        LinearGradient(
                            stops: [
                                .init(color: .clear, location: 0.35),
                                .init(color: Color(red: 0.06, green: 0.06, blue: 0.06).opacity(0.85), location: 0.62),
                                .init(color: Color(red: 0.06, green: 0.06, blue: 0.06), location: 0.78)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .ignoresSafeArea()
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never)) // Hidden default dots so we can place custom dots between title & subtitle
            .ignoresSafeArea()
            
            // Foreground Content & Pinned Bottom Buttons
            VStack(spacing: 0) {
                Spacer()
                
                // Title ("Your" in white + highlighted word in coral)
                HStack(spacing: 8) {
                    Text("Your")
                        .foregroundStyle(.white)
                    Text(slides[currentPage].highlightedWord)
                        .foregroundStyle(accentCoral)
                }
                .font(.system(size: 38, weight: .bold))
                .animation(.easeInOut(duration: 0.2), value: currentPage)
                
                // Custom Page Indicator Dots (placed between Title and Subtitle as shown in mockup)
                HStack(spacing: 8) {
                    ForEach(0..<slides.count, id: \.self) { index in
                        Circle()
                            .fill(currentPage == index ? Color.white : Color.white.opacity(0.35))
                            .frame(width: 6, height: 6)
                    }
                }
                .padding(.top, 16)
                .padding(.bottom, 18)
                
                // Subtitle
                Text(slides[currentPage].subtitle)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .frame(height: 48)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
                
                // Action Buttons
                VStack(spacing: 14) {
                    // Continue with Apple Button
                    Button {
                        // Handle Apple Sign In
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "apple.logo")
                                .font(.system(size: 18, weight: .semibold))
                            Text("Continue with Apple")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.white.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(Color.white.opacity(0.25), lineWidth: 1)
                        )
                    }
                    
                    // Create Account Gradient Button
                    Button {
                        // Handle Create Account
                    } label: {
                        Text("Create Account")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color(red: 1.0, green: 0.35, blue: 0.28),
                                        Color(red: 1.0, green: 0.56, blue: 0.36)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 28)
                
                // Footer Sign In Link
                HStack(spacing: 4) {
                    Text("Already a member?")
                        .foregroundStyle(.white.opacity(0.85))
                    Button {
                        // Handle Sign In
                    } label: {
                        Text("Sign in")
                            .fontWeight(.semibold)
                            .foregroundStyle(accentCoral)
                    }
                }
                .font(.system(size: 14))
                .padding(.top, 20)
                .padding(.bottom, 16)
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    onbording()
}
