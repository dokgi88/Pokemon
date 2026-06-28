//
//  PokemonDetailDTO.swift
//  Pokemon
//
//  Created by mini on 6/22/26.
//

/*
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
 */

struct PokemonDetailDTO: Sendable, Decodable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let base_experience: Int
    let cries: PokemonDetailCriesDTO
    let types: [PokemonDetailTypeDTO]
    let sprites: PokemonDetailSpritesDTO
}

struct PokemonDetailCriesDTO: Sendable, Decodable {
    let latest: String
    let legacy: String
}

struct PokemonDetailTypeDTO: Sendable, Decodable {
    let type: PokemonDetailTypeNameDTO
}

struct PokemonDetailTypeNameDTO: Sendable, Decodable {
    let name: String
}

struct PokemonDetailSpritesDTO: Sendable, Decodable {
    let front_default: String
    let other: PokemonDetailSpritesOtherDTO
    let versions: PokemonDetailSpritesVersionsDTO
}

struct PokemonDetailSpritesOtherDTO: Sendable, Decodable {
    let dream_world: PokemonDetailFrontDefaultDTO
    let home: PokemonDetailFrontDefaultDTO
    let official_artwork: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case dream_world
        case home
        case official_artwork = "official-artwork"
    }
}

struct PokemonDetailFrontDefaultDTO: Sendable, Decodable {
    let front_default: String
}

struct PokemonDetailSpritesVersionsDTO: Sendable, Decodable {
    let generation_i: PokemonImageGenerationIDTO
    let generation_ii: PokemonImageGenerationIIDTO
    let generation_iii: PokemonImageGenerationIIIDTO
    let generation_iv: PokemonImageGenerationIVDTO
    let generation_v: PokemonImageGenerationVDTO
    let generation_vi: PokemonImageGenerationVIDTO
    let generation_vii: PokemonImageGenerationVIIDTO
    
    enum CodingKeys: String, CodingKey {
        case generation_i = "generation-i"
        case generation_ii = "generation-ii"
        case generation_iii = "generation-iii"
        case generation_iv = "generation-iv"
        case generation_v = "generation-v"
        case generation_vi = "generation-vi"
        case generation_vii = "generation-vii"
    }
}

struct PokemonImageGenerationIDTO: Sendable, Decodable {
    let red_blue: PokemonDetailFrontDefaultDTO
    let yellow: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case red_blue = "red-blue"
        case yellow
    }
}

struct PokemonImageGenerationIIDTO: Sendable, Decodable {
    let crystal: PokemonDetailFrontDefaultDTO
    let gold: PokemonDetailFrontDefaultDTO
    let silver: PokemonDetailFrontDefaultDTO
}

struct PokemonImageGenerationIIIDTO: Sendable, Decodable {
    let emerald: PokemonDetailFrontDefaultDTO
    let firered_leafgreen: PokemonDetailFrontDefaultDTO
    let ruby_sapphire: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case emerald
        case firered_leafgreen = "firered-leafgreen"
        case ruby_sapphire = "ruby-sapphire"
    }
}

struct PokemonImageGenerationIVDTO: Sendable, Decodable {
    let diamond_pearl: PokemonDetailFrontDefaultDTO
    let heartgold_soulsilver: PokemonDetailFrontDefaultDTO
    let platinum: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case diamond_pearl = "diamond-pearl"
        case heartgold_soulsilver = "heartgold-soulsilver"
        case platinum
    }
}

struct PokemonImageGenerationVDTO: Sendable, Decodable {
    let black_white: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case black_white = "black-white"
    }
}

struct PokemonImageGenerationVIDTO: Sendable, Decodable {
    let omegaruby_alphasapphire: PokemonDetailFrontDefaultDTO
    let x_y: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case omegaruby_alphasapphire = "omegaruby-alphasapphire"
        case x_y = "x-y"
    }
}

struct PokemonImageGenerationVIIDTO: Sendable, Decodable {
    let ultra_sun_ultra_moon: PokemonDetailFrontDefaultDTO
    
    enum CodingKeys: String, CodingKey {
        case ultra_sun_ultra_moon = "ultra-sun-ultra-moon"
    }
}
