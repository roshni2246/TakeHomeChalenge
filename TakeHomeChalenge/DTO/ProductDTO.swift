//
//  Item.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import Foundation
import SwiftData

struct ProductDTO: Codable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
}
