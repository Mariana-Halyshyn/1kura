//
//  ContentView.swift
//  KursovaApp
//
//  Created by ІПЗ-31/1 on 10.12.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var weatherVM = WeatherViewModel()
    @StateObject var favoritesVM = FavoritesViewModel()
    @State private var isFavoritesActive: Bool = false

    var body: some View {
        NavigationStack {
            WeatherDetailView(viewModel: weatherVM, favoritesVM: favoritesVM)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            isFavoritesActive = true
                        } label: {
                                HStack(spacing: 6) {
                                Image(systemName: "list")
                                Text("Вибрані")
                            }
                        }
                    }
                }
                
                .navigationDestination(isPresented: $isFavoritesActive) {
                    FavoritesView(
                        favoritesVM: favoritesVM,
                        weatherVM: weatherVM,
                        onCitySelect: { selectedCity in
                            weatherVM.fetchWeather(city: selectedCity, lat: nil, lon: nil)
                            isFavoritesActive = false
                        },
                        onToggleSection: { idx in
                            if idx == 0 {
                                isFavoritesActive = false
                            }
                        }
                    )
                }
        }
        .onAppear {
            if weatherVM.currentWeather == nil {
                weatherVM.fetchWeather(city: "Київ", lat: nil, lon: nil)
            }
        }
    }
}

#Preview {
    ContentView()
}
