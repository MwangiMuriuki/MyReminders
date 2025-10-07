//
//  PreviewData.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 07/10/2025.
//

import Foundation
import CoreData

class PreviewData {

    static var myList: MyLists {
        let viewContext = CoreDataProvider.shared.persistentContainer.viewContext
        let request = MyLists.fetchRequest()
        return (try? viewContext.fetch(request).first) ?? MyLists()

    }
}
