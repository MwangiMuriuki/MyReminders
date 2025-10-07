//
//  RemindersService.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 02/10/2025.
//

import Foundation
import CoreData
import UIKit //For UIColor

class RemindersService {
    static var viewContext: NSManagedObjectContext {
        CoreDataProvider.shared.persistentContainer.viewContext
    }

    static func save() throws {
        try viewContext.save()
    }

    static func saveMyList(_ name: String, _ color: UIColor) throws {
        let myList = MyLists(context: viewContext)
        myList.id = UUID()
        myList.listName = name
        myList.color = color

        try save()
    }

    static func saveReminderToList(myList: MyLists, reminderTitle: String) throws {
        let newReminder = ReminderEntity(context: viewContext)
        newReminder.title = reminderTitle
        newReminder.id = UUID()
        myList.addToReminders(newReminder)

        try save()
    }
}
