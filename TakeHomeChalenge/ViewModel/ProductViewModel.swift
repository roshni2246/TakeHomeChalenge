//
//  Item.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import Foundation
import SwiftData
import Combine
@MainActor
class ProductViewModel: ObservableObject {
    
    @Published var isLoading = false
    @Published var errorMessage: String?
    private let service: ProductFetching
    
    init(service: ProductFetching = APIService.shared) {
            self.service = service
        }
    
    func fetch(context: ModelContext) async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let data = try await service.fetchProducts()
            
            try context.delete(model: Product.self) // refresh
            
            data.forEach { context.insert(Product.fromDTO($0)) }
            try context.save()
            
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    func startRealtimeUpdates(context: ModelContext) {
        Task {
            while true {
                try? await Task.sleep(nanoseconds: 15_000_000_000) // 5 sec
                
                let products = try? context.fetch(FetchDescriptor<Product>())
                
                products?.forEach { product in
                    product.status = Utils.randomStatus()
                    product.updatedAt = Date()
                }
                
                try? context.save()
            }
        }
    }
    
}
