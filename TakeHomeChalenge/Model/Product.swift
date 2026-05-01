//
//  Item.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import Foundation
import SwiftData

@Model
final class Product {
    @Attribute(.unique) var id: Int
    var title: String
    var price: Double
    var productDescription: String
    var category: String
    var image: String
    var timestamp: Date
    // 🆕 New fields
    var status: String
    var updatedAt: Date
    
    init(
        id: Int,
        title: String,
        price: Double,
        productDescription: String,
        category: String,
        image: String,
        timestamp: Date = Date(),status: String = "new", updatedAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.price = price
        self.productDescription = productDescription
        self.category = category
        self.image = image
        self.timestamp = timestamp
        self.status = status
        self.updatedAt = updatedAt
    }
}
