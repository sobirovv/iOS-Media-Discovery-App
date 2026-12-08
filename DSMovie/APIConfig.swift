//
//  APIConfig.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 28/12/2025.
//

import Foundation

struct APIConfig: Decodable {
    let tmdbBaseURL: String
    let tmdbAPIKey: String
    let youtubeBaseURL: String
    let youtubeAPIKey: String
    let youtubeSearchURL: String
    
    
    static let shared: APIConfig? = {
        do{
            return try loadConfig()
        } catch {
            print("Failed to load API config: \(error.localizedDescription)")
            return nil 
        }
     
    }()
    
    private static func loadConfig() throws -> APIConfig {
        guard let url = Bundle.main.url(forResource: "APIConfig", withExtension: "json") else {
            throw APIConfigError.fileNotFound
        }
        
        do {                                                // do-catch block is used to execute code that might throw an error,allows us to                                                       handle error gracefully
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(APIConfig.self, from: data)
        } catch let  error as DecodingError{
            throw APIConfigError.decodingFailed(underlyingError: error)
        } catch {
            throw APIConfigError.decodingFailed(underlyingError: error)
        }
    }
}
