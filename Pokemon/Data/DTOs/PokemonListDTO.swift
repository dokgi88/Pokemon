//
//  PokemonListDTO.swift
//  Pokemon
//
//  Created by mini on 6/23/26.
//

struct PokemonListDTO: Sendable, Decodable {
    let next: String
    let results: [PokemonDTO]
}
