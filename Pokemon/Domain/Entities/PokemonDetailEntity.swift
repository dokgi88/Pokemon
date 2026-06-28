//
//  PokemonDetailEntity.swift
//  Pokemon
//
//  Created by mini on 6/22/26.
//

struct PokemonDetailEntity: Sendable, Identifiable, Equatable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let base_experience: Int
    let type: String
    let images: [String]
    let cry_latest: String
    let cry_legacy: String
    var isGotcha: Bool
}
