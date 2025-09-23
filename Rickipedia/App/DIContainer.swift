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
    private let charactersRepository: CharactersRepository

    let getCharactersUseCase: GetCharactersUseCase
    let getCharacterDetailsUseCase: GetCharacterDetailsUseCase
    
    init() {
        apiClient = APIClient()
        cacheManager = CacheManager()
        
        let remoteDataSource = CharactersRemoteDataSourceImpl(client: apiClient)
        let localDataSource = CharactersLocalDataSourceImpl(cache: cacheManager)
        let mapper = CharactersMapper()
        
        charactersRepository = CharactersRepositoryImpl(
            remote: remoteDataSource,
            local: localDataSource,
            mapper: mapper
        )
        
        getCharactersUseCase = GetCharactersUseCase(repository: charactersRepository)
        getCharacterDetailsUseCase = GetCharacterDetailsUseCase(repository: charactersRepository)
    }
}
