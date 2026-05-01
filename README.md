# TakeHomeChalenge

# TakeHomeChallenge — iOS Product Listing App

An iOS application built with **SwiftUI** and **SwiftData** that fetches a product list from a remote API, persists it locally for offline access, and simulates real-time status updates on each product.

---

## Setup & Run

### Requirements

| Tool | Version |
|------|---------|
| Xcode | 15.0+ |
| iOS Deployment Target | iOS 17.0+ |
| Swift | 5.9+ |

> No third-party dependencies — the project uses only Apple frameworks (SwiftUI, SwiftData, Combine, Network).

## Architecture Overview

The project follows **MVVM** with a clean separation between data, business logic, and presentation layers.

```
┌─────────────────────────────────────────────┐
│                    View Layer                │
│  ContentView ──────────── ProductDetailView  │
│       │                                      │
│  @Query (SwiftData)   NavigationLink         │
└───────┬─────────────────────────────────────┘
        │ ModelContext
┌───────▼─────────────────────────────────────┐
│               ViewModel Layer               │
│             ProductViewModel                │
│  • fetch(context:)  – load & persist        │
│  • startRealtimeUpdates(context:)           │
└───────┬─────────────────────────────────────┘
        │ ProductFetching protocol
┌───────▼─────────────────────────────────────┐
│              Network / API Layer            │
│  APIService (singleton)                     │
│  • fetchProducts() → [ProductDTO]           │
│  NetworkMonitor (Combine + NWPathMonitor)   │
└───────┬─────────────────────────────────────┘
        │ DTO → Domain mapping
┌───────▼─────────────────────────────────────┐
│            Data / Persistence Layer         │
│  Product (@Model, SwiftData)                │
│  ProductDTO (Codable)                       │
│  Product+Mapper (fromDTO)                   │
└─────────────────────────────────────────────┘
```

### Layer Responsibilities

**View (`View/`)**  
`ContentView` observes `ProductViewModel` for loading/error state and uses SwiftData's `@Query` macro for live product data. `ProductDetailView` displays full product details using `AsyncImage` for lazy image loading.

**ViewModel (`ViewModel/`)**  
`ProductViewModel` is `@MainActor`-bound and owns the fetch lifecycle — triggering network calls, delegating persistence to the `ModelContext`, and driving the 15-second status polling loop.

**Network (`Network/`, `APIManager/`, `Protocol/`)**  
`APIService` conforms to the `ProductFetching` protocol, keeping the ViewModel decoupled from the concrete network implementation. `NetworkMonitor` uses `NWPathMonitor` to publish real-time connectivity state into the UI.

**Data (`Model/`, `DTO/`, `Mapping/`)**  
`ProductDTO` is a plain `Codable` struct used only for JSON decoding. `Product` is the persisted `@Model` class with extra fields (`status`, `updatedAt`). `Product+Mapper` contains the single mapping function, keeping that logic isolated and testable.

**Utils (`Utils/`)**  
`Constants.swift` centralises all API endpoint strings. `Utils.swift` holds stateless helpers for status colour coding and random status generation.

---
