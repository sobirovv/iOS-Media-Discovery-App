//
//  Errors.swift                                                                                    enums are used for grouping related
//  DSMovie                                                                                         values.like a list of options/categories
//
//  Created by Dilshod Sobirov on 28/12/2025.
//

import Foundation

enum APIConfigError: Error, LocalizedError {
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "API Configuration file not found"
        case  .dataLoadingFailed(underlyingError: let error):
            return "Data loading failed: \(error.localizedDescription)"
        case  .decodingFailed(underlyingError: let error):
            return "Decoding failed: \(error.localizedDescription)"
        }
    }
}

enum NetworkError: Error, LocalizedError {
    case badURLResponse(underlyingError: Error)
    case missingConfig
    case urlBuildingFailed
    
    
    var errorDescription: String? {
        switch self {
        case .badURLResponse(underlyingError: let error):
            return "Bad URL response: \(error.localizedDescription)"
        case .missingConfig:
            return "Missing API Configuration"
        case .urlBuildingFailed:
            return "URL Building failed"
        }
    } 
}
