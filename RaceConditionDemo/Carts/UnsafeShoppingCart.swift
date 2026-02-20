//
//  UnsafeShoppingCart.swift
//  RaceConditionDemo
//
//  Created by Abraham Gonzalez Puga on 20/02/26.
//

// This versions crashes right away due a violent race condition EXC_BAD_ACCESS
// Two threads tried to modify the items array at the same time
//// MARK: - ❌ Unsafe version
//class UnsafeShoppingCart {
//    private var items: [CartItem] = []
//    
//    func addItem(_ item: CartItem) {
//        items.append(item) // ⚠️ No thread-safe
//    }
//    
//    func total() -> Double {
//        items.reduce(.zero, { $0 + $1.price }) // ⚠️ No thread-safe
//    }
//    
//    var count: Int {
//        items.count
//    }
//}

// MARK: - ❌ Unsafe version
class UnsafeShoppingCart {
    private(set) var count = 0
    private var totalPrice = 0.0
    
    func addItem(_ item: CartItem) {
        count += 1
        totalPrice += item.price
    }
    
    func total() -> Double {
        self.totalPrice
    }
}
