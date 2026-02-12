//
//  WishModel.swift
//  Wishlist-SwiftData
//
//  Created by tiberiu.chirila on 11.02.2026.
//

import Foundation
import SwiftData

@Model
class Wish {
    var title: String
    
    init(title: String) {
        self.title = title
    }
}
