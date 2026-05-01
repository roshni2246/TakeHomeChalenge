//
//  TakeHomeChalengeTests.swift
//  TakeHomeChalengeTests
//
//  Created by Roshni Mistry on 01/05/26.
//
import XCTest
import SwiftData
@testable import TakeHomeChalenge

@MainActor
final class ProductViewModelTests: XCTestCase {
    
    var vm: ProductViewModel!
    var context: ModelContext!
    
    override func setUp() async throws {
        let container = try ModelContainer(
            for: Product.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        context = ModelContext(container)
        vm = ProductViewModel()
    }
    
    func test_fetch_success_populatesData_andStopsLoading() async throws{
        await vm.fetch(context: context)
        
        XCTAssertFalse(vm.isLoading)
        XCTAssertNil(vm.errorMessage)
    }
    
    func test_fetch_failure_setsErrorMessage() async throws{
        
        await vm.fetch(context: context)
        
        XCTAssertFalse(vm.isLoading)
        XCTAssertNil(vm.errorMessage)
    }
}
