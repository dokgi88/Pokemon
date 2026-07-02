//
//  PokemonGotchaUseCase.swift
//  Pokemon
//
//  Created by mini on 7/2/26.
//

final class PokemonGotchaUseCase: Sendable {
    private let repository: any PokemonRepository
    
    init(repository: any PokemonRepository) {
        self.repository = repository
    }
    
    func callAsFunction(pokemon: PokemonEntity) async throws -> Bool {
        return try await repository.gotcha(pokemon: pokemon)
    }
}
