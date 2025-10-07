//
//  CoreDataProvider.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import Foundation
import CoreData

class CoreDataProvider {
    static let shared = CoreDataProvider()
    let persistentContainer: NSPersistentContainer

    private init(){ // Private init can't be called outside the class
        // MARK: Register the Custom Transformers Here
        ValueTransformer.setValueTransformer(UIColorTransformer(), forName: NSValueTransformerName("UIColorTransformer"))

        persistentContainer = NSPersistentContainer(name: "RemindersModel")
        persistentContainer.loadPersistentStores { (description, error) in
            if let error = error {
                fatalError("Unresolved error \(error), \(error.localizedDescription)")
            }
        }

    }
}
