//
//  ContentView.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//
import SwiftUI

struct ProductDetailView: View {
    
    let product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                AsyncImage(url: URL(string: product.image)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 250)
                
                Text(product.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("₹\(product.price, specifier: "%.2f")")
                    .font(.title3)
                    .foregroundColor(.green)
                
                Text(product.category)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Text(product.productDescription)
                    .font(.body)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
