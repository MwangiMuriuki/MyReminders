//
//  MyLists+CoreDataProperties.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import Foundation
import CoreData
import UIKit

extension MyLists {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<MyLists> {
        return NSFetchRequest<MyLists>(entityName: "MyLists")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var listName: String?
    @NSManaged public var color: UIColor?
}

extension MyLists: Identifiable {

}

// MARK: - These are generally generated automatically by XCode if Codegen is set to 'ClassDefinition'
extension MyLists {
    @objc(addRemindersObject:)
    @NSManaged public func addToReminders(_ value: ReminderEntity)

    @objc(removeRemindersObject:)
    @NSManaged public func removeFromReminders(_ value: ReminderEntity)

    @objc(addReminders:)
    @NSManaged public func addToReminders(_ values: NSSet)

    @objc(removeReminders:)
    @NSManaged public func removeFromReminders(_ values: NSSet)
}


