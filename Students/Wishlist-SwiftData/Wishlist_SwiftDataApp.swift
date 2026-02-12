//
//  Wishlist_SwiftDataApp.swift
//  Wishlist-SwiftData
//
//  Created by tiberiu.chirila on 11.02.2026.
//

import SwiftUI
import SwiftData

@main
struct Wishlist_SwiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Wish.self)
        }
    }
}
