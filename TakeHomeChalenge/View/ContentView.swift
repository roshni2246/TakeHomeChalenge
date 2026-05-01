//
//  ContentView.swift
//  TakeHomeChalenge
//
//  Created by Roshni Mistry on 01/05/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Product.id) private var products: [Product]
    @StateObject private var vm = ProductViewModel()
    @StateObject private var network = NetworkMonitor()
    var body: some View {
        NavigationStack {
            Group {
                HStack(spacing: 6) {
                    Text("Products")
                        .font(.headline)
                    Spacer()
                    Circle()
                        .fill(network.isConnected ? .green : .red)
                        .frame(width: 8, height: 8)
                    Text(network.isConnected ? "Online" : "Offline")
                        .font(.headline)
                }.padding()
                // ⏳ Loading (first time)
                if vm.isLoading && products.isEmpty {
                    ProgressView("Loading...")
                }
                
                // ❌ Error
                else if let error = vm.errorMessage {
                    VStack(spacing: 12) {
                        Text("Something went wrong")
                            .font(.headline)
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Button("Retry") {
                            Task { await vm.fetch(context: context) }
                        }
                    }
                }
                
                // 📭 Empty
                else if products.isEmpty {
                    VStack(spacing: 12) {
                        Text("No Products")
                            .font(.headline)
                        Text("Pull to refresh")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                // ✅ Data
                else {
                    List(products) { p in
                        NavigationLink {
                            ProductDetailView(product: p)
                        } label: {
                            VStack(alignment: .leading,spacing: 5) {
                                Text(p.title).font(.headline)
                                Text("₹\(p.price, specifier: "%.2f")")
                                    .foregroundColor(.purple)
                                Text("Status: \(p.status)")
                                       .font(.caption)
                                       .foregroundColor(Utils.color(for: p.status))
                                Text("Updated at: \(p.updatedAt, style: .relative) ago")
                                       .font(.caption)
                                       .foregroundColor(Utils.color(for: p.status))
                            }
                        }
                    }
                    .refreshable {
                        await vm.fetch(context: context)
                    }
                }
            }
            .navigationBarHidden(true)
            .task {
                if products.isEmpty {
                    await vm.fetch(context: context)
                }
                vm.startRealtimeUpdates(context: context)
            }
        }
    }
    
}
