//
//  Player.swift
//  IMposter
//
//  Created by karena  on 12/27/25.
//

import Foundation

struct Player: Identifiable {
    let id = UUID()
    var name: String
    var isImposter: Bool = false
}

