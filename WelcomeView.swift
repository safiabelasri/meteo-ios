import SwiftUI
import CoreLocationUI

struct WelcomeView: View {
    @State private var showWeather = false
    @State private var locationManager = LocationManager()

    var body: some View {
        NavigationView {
            ZStack {
                // Fond dégradé
                LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.9), Color.indigo]),
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                VStack(spacing: 40) {
                    Spacer()

                    // Titre animé
                    VStack(spacing: 12) {
                        Text("🌤️ Bienvenue !")
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(.white)

                        Text("Découvrez la météo en temps réel où que vous soyez.")
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.85))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .animation(.easeIn(duration: 1.2), value: showWeather)

                    // Image illustrant la météo
                    Image(systemName: "globe.europe.africa.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 180)
                        .foregroundColor(.white.opacity(0.8))
                        .shadow(radius: 10)

                    Spacer()

                    // Bouton de localisation
                    LocationButton(.currentLocation) {
                        locationManager.requestLocation()
                        showWeather = true
                    }
                    .symbolVariant(.fill)
                    .labelStyle(.titleAndIcon)
                    .foregroundColor(.white)
                    .tint(.purple)
                    .clipShape(Capsule())
                    .frame(height: 55)
                    .padding(.horizontal, 40)

                    NavigationLink(destination: WeatherView(weather: previewWeather), isActive: $showWeather) {
                        EmptyView()
                    }

                    Spacer()
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}
