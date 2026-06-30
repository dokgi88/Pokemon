//
//  PokemonRepository.swift
//  Pokemon
//
//  Created by mini on 6/30/26.
//

import Foundation

protocol PokemonRepository: Sendable {
    func getPokemonList() async throws -> [PokemonEntity]
    func getPokemonDetail(id: Int?, name: String?) async throws -> PokemonDetailEntity
    func gotcha(pokemon: PokemonEntity) async throws -> Bool
}

extension PokemonRepository {
    func getPokemonDetail(id: Int? = nil, name: String? = nil) async throws -> PokemonDetailEntity {
        try await getPokemonDetail(id: id, name: name)
    }
}
