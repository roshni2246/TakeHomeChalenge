//
//  Utils.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import SwiftUI

class Utils {
   class func randomStatus() -> String {
        ["new", "in_progress", "done", "cancelled"].randomElement()!
    }
    class func color(for status: String) -> Color {
        switch status {
        case "new": return .blue
        case "in_progress": return .orange
        case "done": return .green
        case "cancelled": return .red
        default: return .gray
        }
    }
}
