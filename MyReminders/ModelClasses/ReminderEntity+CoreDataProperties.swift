//
//  ReminderModel+CoreDataProperties.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 07/10/2025.
//

import Foundation
import CoreData
import UIKit

extension ReminderEntity {

    @nonobjc public class func fetchRemindersRequest() -> NSFetchRequest<ReminderEntity> {
        return NSFetchRequest<ReminderEntity>(entityName: "ReminderEntity")
    }

    @NSManaged public var id: UUID
    @NSManaged public var isCompleted: Bool
    @NSManaged public var notes: String?
    @NSManaged public var reminderDate: Date?
    @NSManaged public var reminderTime: Date?
    @NSManaged public var title: String
    @NSManaged public var list: MyLists

}

extension ReminderEntity : Identifiable {

}

