//
//  PokemonEntity.swift
//  Pokemon
//
//  Created by mini on 6/22/26.
//

struct PokemonEntity: Sendable, Identifiable, Equatable {
    let id: Int
    let name: String
    let imageUrl: String
    var isGotcha: Bool
}
