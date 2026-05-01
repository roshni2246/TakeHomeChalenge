//
//  Item.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import Foundation
import SwiftData

class APIService : ProductFetching{
    
    static let shared = APIService()

    func fetchProducts() async throws -> [ProductDTO] {
        guard let url = URL(string: APIEndPoint.getAllProductList.url) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([ProductDTO].self, from: data)
    }
}
