//
//  Constants.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//
enum APIEndPoint {
    case getAllProductList
    
    var url: String {
        switch self {
        case .getAllProductList:
            return "https://fakestoreapi.com/products"
        }
    }
}
