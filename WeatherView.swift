import SwiftUI
import MapKit

struct WeatherView: View {
    var weather: ResponseBody
    @Environment(\.presentationMode) var presentationMode
    @State private var animateIcon = false

    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.indigo.opacity(0.8), Color.cyan.opacity(0.7)]),
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                // 🔙 Bouton retour
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "arrow.left.circle.fill")
                            .font(.system(size: 35))
                            .foregroundColor(.white)
                            .shadow(radius: 6)
                    }
                    Spacer()
                }
                .padding(.horizontal)

                // 🏙️ Ville & date
                VStack(alignment: .leading, spacing: 8) {
                    Text(weather.name)
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)

                    Text("Today, \(Date().formatted(.dateTime.month().day().hour().minute()))")
                        .foregroundColor(.white.opacity(0.85))
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                // ☁️ Météo principale
                VStack(spacing: 20) {
                    HStack {
                        VStack(spacing: 10) {
                            Image(systemName: iconFor(weather: weather.weather[0].main))
                                .resizable()
                                .frame(width: 55, height: 55)
                                .foregroundColor(.white)
                                // Suppression de l'animation
//                                .scaleEffect(animateIcon ? 1.1 : 1)
//                                .animation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true), value: animateIcon)

                            Text(weather.weather[0].main)
                                .font(.title2)
                                .foregroundColor(.white.opacity(0.9))
                        }

                        Spacer()

                        Text(weather.main.feelsLike.roundDouble() + "°")
                            .font(.system(size: 88, weight: .bold))
                            .foregroundColor(.white)
                            .shadow(radius: 10)
                    }
                    .padding(.horizontal)

                    // 🗺️ Carte intégrée à la place de l'image
                    WeatherMapView(coordinate: CLLocationCoordinate2D(
                        latitude: weather.coord.lat,
                        longitude: weather.coord.lon
                    ))
                    .frame(height: 220)
                    .cornerRadius(25)
                    .shadow(radius: 10)
                    .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.top)

            // 📊 Détails météo
            VStack {
                Spacer()
                VStack(alignment: .leading, spacing: 20) {
                    Text("Weather details")
                        .font(.title3)
                        .bold()
                        .foregroundColor(.white)

                    HStack {
                        WeatherRow(logo: "thermometer", name: "Min temp", value: "\(weather.main.tempMin.roundDouble())°")
                        Spacer()
                        WeatherRow(logo: "thermometer", name: "Max temp", value: "\(weather.main.tempMax.roundDouble())°")
                    }

                    HStack {
                        WeatherRow(logo: "wind", name: "Wind speed", value: "\(weather.wind.speed.roundDouble()) m/s")
                        Spacer()
                        WeatherRow(logo: "humidity", name: "Humidity", value: "\(weather.main.humidity.roundDouble())%")
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .shadow(radius: 10)
                .padding(.horizontal)
            }
            .padding(.bottom, 35)
        }
        .onAppear {
            // Désactivation de l'animation des nuages
            animateIcon = false
        }
        .preferredColorScheme(.dark)
    }

    func iconFor(weather: String) -> String {
        switch weather.lowercased() {
        case "clear":
            return "sun.max.fill"
        case "clouds":
            return "cloud.fill"
        case "rain":
            return "cloud.rain.fill"
        case "snow":
            return "snow"
        case "thunderstorm":
            return "cloud.bolt.rain.fill"
        default:
            return "cloud.sun.fill"
        }
    }
}

struct WeatherMapView: View {
    var coordinate: CLLocationCoordinate2D
    @State private var region: MKCoordinateRegion

    init(coordinate: CLLocationCoordinate2D) {
        self.coordinate = coordinate
        _region = State(initialValue: MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.3, longitudeDelta: 0.3)
        ))
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [MapPin(coordinate: coordinate)]) { pin in
            MapMarker(coordinate: pin.coordinate, tint: .red)
        }
    }
}

struct MapPin: Identifiable {
    let id = UUID()
    var coordinate: CLLocationCoordinate2D
}
