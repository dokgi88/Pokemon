//
//  FetchPokemonListUseCase.swift
//  Pokemon
//
//  Created by mini on 7/1/26.
//

final class FetchPokemonListUseCase: Sendable {
    private let repository: any PokemonRepository
    
    init(repository: any PokemonRepository) {
        self.repository = repository
    }
    
    func callAsFunction() async throws -> [PokemonEntity] {
        return try await repository.getPokemonList()
    }
}
