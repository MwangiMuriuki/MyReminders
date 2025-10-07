//
//  MyRemindersApp.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import SwiftUI
import CoreData

@main
struct MyRemindersApp: App {
    let persistenceController = CoreDataProvider.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(\.managedObjectContext, persistenceController.persistentContainer.viewContext)
        }
    }
}
