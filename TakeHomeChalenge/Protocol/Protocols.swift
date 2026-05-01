//
//  Protocols.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//


protocol ProductFetching {
    func fetchProducts() async throws -> [ProductDTO]
}
