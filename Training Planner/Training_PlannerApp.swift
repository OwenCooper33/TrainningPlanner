//
//  Training_PlannerApp.swift
//  Training Planner
//
//  Created by Owen Cooper on 2/18/26.
//

import SwiftUI
import CoreData

@main
struct Training_PlannerApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
