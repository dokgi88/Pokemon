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
    var height: Int
    var weight: Int
    var base_experience: Int
    var type: String
    var images: [String]
    var cry_latest: String
    var cry_legacy: String
    var isGotcha: Bool
    
    init(id: Int, name: String, height: Int, weight: Int, base_experience: Int, type: String, images: [String], cry_latest: String, cry_legacy: String, isGotcha: Bool) {
        self.id = id
        self.name = name
        self.height = height
        self.weight = weight
        self.base_experience = base_experience
        self.type = type
        self.images = images
        self.cry_latest = cry_latest
        self.cry_legacy = cry_legacy
        self.isGotcha = isGotcha
    }
}
