//
//  FetchPokemonDetailUseCase.swift
//  Pokemon
//
//  Created by mini on 7/2/26.
//

final class FetchPokemonDetailUseCase: Sendable {
    private let repository: any PokemonRepository
    
    init(repository: any PokemonRepository) {
        self.repository = repository
    }
    
    func callAsFunction(id: Int? = nil, name: String? = nil) async throws -> PokemonDetailEntity {
        return try await repository.getPokemonDetail(id: id, name: name)
    }
}
