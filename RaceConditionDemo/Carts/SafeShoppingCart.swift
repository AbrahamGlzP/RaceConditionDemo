//
//  SafeShoppingCart.swift
//  RaceConditionDemo
//
//  Created by Abraham Gonzalez Puga on 20/02/26.
//

// MARK: ✅ Safe version using Actor
actor SafeShoppingCart {
    private var items: [CartItem] = []
    
    func addItem(_ item: CartItem) {
        items.append(item)
    }
    
    func total() -> Double {
        items.reduce(.zero, { $0 + $1.price })
    }
    
    var count: Int {
        items.count
    }
}
