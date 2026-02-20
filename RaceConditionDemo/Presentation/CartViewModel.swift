//
//  CartViewModel.swift
//  RaceConditionDemo
//
//  Created by Abraham Gonzalez Puga on 20/02/26.
//

import SwiftUI

@Observable
@MainActor
class CartViewModel {
    var unsafeCount = 0
    var safeCount = 0
    var unsafeTotal = 0.0
    var safeTotal = 0.0
    var isRunning = false
    var log: [String] = []
    
    private let unsafeCart = UnsafeShoppingCart()
    private let safeCart = SafeShoppingCart()
    
    // Simulates multiple users adding items at the same time
    func runTest() async {
        
        isRunning = true
        log = []
        resetValues()
        
        let items = [
            CartItem(id: 0, name: "iPhone", price: 999.0),
            CartItem(id: 0, name: "iPad", price: 799.0),
            CartItem(id: 0, name: "Mac", price: 1299.0),
            CartItem(id: 0, name: "Watch", price: 399.0),
            CartItem(id: 0, name: "AirPods", price: 249.0)
        ]
        
        log.insert("🚀 Initiating 500 operations in parallel...", at: 0)
        
        // 500 task in parallel adding items
        
        await withTaskGroup(of: Void.self) { group in
            for i in 0..<500 {
                group.addTask {
                    let item = items[i % items.count]
                    
                    // ❌ Unsafe - could cause a race condition
                    await self.unsafeCart.addItem(item)
                    
                    // ✅ Safe - actor serializes the access
                    await self.safeCart.addItem(item)
                }
            }
        }
        
        unsafeCount = unsafeCart.count
        unsafeTotal = unsafeCart.total()
        
        safeCount = await safeCart.count
        safeTotal = await safeCart.total()
        
        log.insert("✅ Safe cart: \(safeCount) items", at: 0)
        log.insert("⚠️ Unsafe cart \(unsafeCount) items(waiting for: 500)", at: 0)
        log.insert("📊 Test completed", at: 0)
        
        isRunning = false
        
    }
    
    private func resetValues() {
        unsafeCount = 0
        safeCount = 0
        unsafeTotal = 0.0
        safeTotal = 0.0
    }
}
