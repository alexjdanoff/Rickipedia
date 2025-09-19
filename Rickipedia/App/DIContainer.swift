//
//  DIContainer.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import Foundation
import Networking

final class DIContainer {
    private let apiClient: APIClientProtocol
    private let cacheManager: CacheManagerProtocol
    private let apiService: RickAndMortyAPIProtocol
    private let charactersRepository: CharactersRepository

    let getCharactersUseCase: GetCharactersUseCase
    let getCharacterDetailsUseCase: GetCharacterDetailsUseCase
    
    init() {
        apiClient = APIClient()
        cacheManager = CacheManager()
        apiService = RickAndMortyAPI(apiClient: apiClient)
        
        let cacheDataSource = CharactersCacheDataSource(cache: cacheManager)
        charactersRepository = CharactersRepositoryImpl(
            api: apiService,
            cacheDataSource: cacheDataSource
        )
        
        getCharactersUseCase = GetCharactersUseCase(repository: charactersRepository)
        getCharacterDetailsUseCase = GetCharacterDetailsUseCase(repository: charactersRepository)
    }
}
