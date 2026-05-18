//
//  FirebaseRemoteConfigManager.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import FirebaseRemoteConfig

final class FirebaseRemoteConfigManager {

    static let shared = FirebaseRemoteConfigManager()

    private let remoteConfig = RemoteConfig.remoteConfig()

    private init() {
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        remoteConfig.configSettings = settings
        remoteConfig.setDefaults(["show_movie_ratings": true as NSObject])
    }

    func fetchConfig() async throws {
        try await remoteConfig.fetchAndActivate()
    }

    var showMovieRatings: Bool {
        remoteConfig["show_movie_ratings"].boolValue
    }
    
}
