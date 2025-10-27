//
//  PLANTApp.swift
//  PLANT
//
//  Created by Asma Alqahtani on 04/05/1447 AH.
//

import SwiftUI

@main
struct plants__App: App {
    @StateObject private var store = PlantStore()
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                Fpage()
            }
            .environmentObject(store)
            .task {
                NotificationManager.shared.requestAuthorization()
            }
        }
    }
}

