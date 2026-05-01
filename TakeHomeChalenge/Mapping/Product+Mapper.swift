//
//  Item.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import Foundation
import SwiftData

extension Product {
    static func fromDTO(_ dto: ProductDTO) -> Product {
        Product(
            id: dto.id,
            title: dto.title,
            price: dto.price,
            productDescription: dto.description,
            category: dto.category,
            image: dto.image,
            status: "new",
            updatedAt: Date()
        )
    }
}
