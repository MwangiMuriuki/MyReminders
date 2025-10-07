//
//  UIColorTransformer.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 07/10/2025.
//

import Foundation
import UIKit

class UIColorTransformer: ValueTransformer {

    /// Archive the UIColor and return its data value
    override func transformedValue(_ value: Any?) -> Any? {

        guard let color = value as? UIColor else { return nil }

        do {
            let data = try NSKeyedArchiver.archivedData(withRootObject: color, requiringSecureCoding: true)
            return data
        }
        catch {
            return nil
        }

    }

    /// Get the data and Unarchive it back to UIColor
    override func reverseTransformedValue(_ value: Any?) -> Any? {
        guard let data = value as? Data else { return nil }

        do {
            let color = try NSKeyedUnarchiver.unarchivedObject(ofClass: UIColor.self, from: data)
            return color

        } catch {
            return nil
        }
    }

}
