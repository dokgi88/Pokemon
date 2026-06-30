//
//  PokemonSDModel.swift
//  Pokemon
//
//  Created by mini on 6/30/26.
//

import SwiftData

@Model
final class PokemonSDModel {
    @Attribute(.unique) var id: Int
    var name: String
    var imageUrl: String?
    
    init(id: Int, name: String, imageUrl: String? = nil) {
        self.id = id
        self.name = name
        self.imageUrl = imageUrl
    }
}
