//
//  DateConverter.swift
//  SkyStyle
//
//  Created by Ferid on 09.03.26.
//

import Foundation


extension Date {
    static func convertDate(timeStamp: Int) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d"
        let date = Date(timeIntervalSince1970: TimeInterval(timeStamp))
        return formatter.string(from: date)
    }
}
