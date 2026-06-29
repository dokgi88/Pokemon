//
//  PokemonDetailSDModel.swift
//  Pokemon
//
//  Created by mini on 6/29/26.
//

import SwiftData

@Model
final class PokemonDetailSDModel {
    @Attribute(.unique) var id: Int
    var name: String
    var imageUrl: String?
    var isGotcha: Bool
    
    init(id: Int, name: String, imageUrl: String? = nil, isGotcha: Bool) {
        self.id = id
        self.name = name
        self.imageUrl = imageUrl
        self.isGotcha = isGotcha
    }
}
