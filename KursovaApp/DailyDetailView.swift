//
//  DailyDetailView.swift
//  KursovaApp
//
//  Created by ІПЗ-31/1 on 10.12.2025.
//

import SwiftUI

struct DailyDetailView: View {
    @Environment(\.dismiss) var dismiss
    let dayForecast: [ForecastEntry]
    let dayName: String
    
    private var fullDateString: String {
        guard let first = dayForecast.first else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy"
        formatter.locale = Locale(identifier: "uk_UA")
        return formatter.string(from: first.date)
    }
    
    private func getBackgroundGradient(for item: ForecastEntry?) -> [Color] {
        guard let weatherData = item else {
            return [Color(red: 0.1, green: 0.1, blue: 0.2), Color(red: 0.3, green: 0.3, blue: 0.4)]
        }
        let mainCondition = weatherData.weather.first?.main ?? "Default"
        let temp = weatherData.main.temp
        
        switch mainCondition {
        case "Thunderstorm": return [Color(red: 0.3, green: 0.1, blue: 0.4), Color(red: 0.1, green: 0.1, blue: 0.15)]
        case "Snow": return [Color(red: 0.6, green: 0.7, blue: 0.9), Color(red: 0.85, green: 0.9, blue: 0.95)]
        case "Rain", "Drizzle": return [Color(red: 0.3, green: 0.4, blue: 0.6), Color(red: 0.4, green: 0.5, blue: 0.7)]
        default: break
        }
        
        if temp >= 30 { return [Color(red: 0.9, green: 0.5, blue: 0.1), Color(red: 1.0, green: 0.8, blue: 0.4)] }
        else if temp >= 15 { return [Color(red: 0.2, green: 0.6, blue: 0.85), Color(red: 0.6, green: 0.8, blue: 1.0)] }
        else if temp >= 5 { return [Color(red: 0.4, green: 0.5, blue: 0.6), Color(red: 0.7, green: 0.75, blue: 0.8)] }
        else { return [Color(red: 0.2, green: 0.2, blue: 0.5), Color(red: 0.4, green: 0.4, blue: 0.7)] }
    }
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: getBackgroundGradient(for: dayForecast.first)), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack(spacing: 0) {
                CustomHeaderView(dayName: dayName, fullDateString: fullDateString, dismiss: dismiss)
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(dayForecast, id: \.dt) { item in
                            DetailedForecastRow(item: item)
                        }
                    }.padding()
                }.scrollBounceBehavior(.basedOnSize)
            }
            .foregroundColor(.white)
            .shadow(color: .black.opacity(0.4), radius: 3, x: 0, y: 1)
        }
    }
    
    private struct CustomHeaderView: View {
        let dayName: String
        let fullDateString: String
        let dismiss: DismissAction
        
        var body: some View {
            VStack(spacing: 5) {
                HStack {
                    Spacer()
                    Button("Закрити") { dismiss() }
                        .foregroundColor(.white).padding(.trailing, 16)
                }.padding(.top, 40)
                Text(dayName).font(.largeTitle).bold()
                Text("Дата: \(fullDateString)").font(.headline)
            }.padding(.bottom, 20)
        }
    }
}
