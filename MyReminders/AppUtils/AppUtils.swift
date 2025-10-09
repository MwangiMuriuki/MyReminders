//
//  AppUtils.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 09/10/2025.
//

import Foundation
import SwiftUI
import UIKit

class AppUtils {
    static let shared = AppUtils()
    private init() { }


    func dateConverter(dateString: Date) -> String {
        let calendar = Calendar.current

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "EEEE, MMM d, yyyy"

        if calendar.isDate(Date(), inSameDayAs: dateString) {
            return "Today"
        }
        else {
            return dateFormatter.string(from: dateString)
        }
    }

    func timeConverter(timeString: Date) -> String {
        let calendar = Calendar.current

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"

        return dateFormatter.string(from: timeString)

//        if calendar.isDate(Date(), inSameDayAs: dateString) {
//            return "Today"
//        }
//        else {
//            return dateFormatter.string(from: dateString)
//        }
    }

//    var formattedDate: String {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "EEEE, MMM d, yyyy"
//        return formatter.string(from: reminderDate)
//    }
}
