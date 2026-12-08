//
//  DataFetcher.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 28/12/2025.
//

import Foundation

struct DataFetcher {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    let tmdbBaseURL = APIConfig.shared?.tmdbBaseURL
    let tmdbAPIKey = APIConfig.shared?.tmdbAPIKey
    let youtubeSearchURL = APIConfig.shared?.youtubeSearchURL
    let youtubeAPIKey = APIConfig.shared?.youtubeAPIKey

    func fetchTitles(for media: String, by type: String, with title: String? = nil) async throws -> [Title] {
        let fetchTitlesURL = try buildURL( media: media, type: type, searchPhrase: title)
        
        guard let fetchTitlesURL = fetchTitlesURL else {
            throw NetworkError.urlBuildingFailed
        }
        
        // print(fetchTitlesURL)
        var titles = try await fetchAndDecode(url: fetchTitlesURL, type: TMDBAPIObject.self).results
        
        Constants.addPosterPath(to: &titles)
        return titles
    }
        
    
    
    func fetchVideoId(for title: String) async throws -> String {
        guard let baseSearchURL = youtubeSearchURL else {
            throw NetworkError.missingConfig
        }
        
        guard let searchAPIKey = youtubeAPIKey else {
            throw NetworkError.missingConfig
        }
        
        let trailerSearch = title + YoutubeURLStrings.space.rawValue + YoutubeURLStrings.trailer.rawValue
        
        guard let fetchVideoURL = URL(string: baseSearchURL)?.appending(queryItems: [
            URLQueryItem(name: YoutubeURLStrings.queryShorten.rawValue, value: trailerSearch),
            URLQueryItem(name: YoutubeURLStrings.key.rawValue, value: searchAPIKey),
            
        ]) else {
            throw NetworkError.urlBuildingFailed
        }
        // print(fetchVideoURL)
        
        let response = try await fetchAndDecode(url: fetchVideoURL, type: YoutubeSearchResponse.self)
        
        // Filter for the first result that actually has a videoId
        // (search results can include channels/playlists with no videoId)
        guard let videoId = response.items?.compactMap({ $0.id?.videoId }).first else {
            throw NetworkError.urlBuildingFailed
        }
        
        return videoId
    }
    
    func fetchAndDecode<T: Decodable>(url: URL , type: T.Type) async throws -> T {
        let (data, urlResponse) = try await session.data(from: url)

        guard let response = urlResponse as? HTTPURLResponse,response.statusCode == 200 else {
            throw NetworkError.badURLResponse(underlyingError: NSError(
                    domain: "DataFetcher",
                    code: (urlResponse as? HTTPURLResponse)?.statusCode ?? -1,
                    userInfo: [NSLocalizedDescriptionKey: "Invalid HTTP response"]))
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(type, from: data)
    }
    
    private func buildURL(media: String, type: String, searchPhrase: String? = nil) throws -> URL? {
        guard let baseURL = tmdbBaseURL,
              let apiKey = tmdbAPIKey else {
            throw NetworkError.missingConfig
        }
        
        var path: String
        
        if type == "trending" {
            path = "3/\(type)/\(media)/day"
        } else if type == "top_rated" || type == "upcoming"{
            path = "3/\(media)/\(type)"
        } else if type == "search"{
            path = "3/\(type)/\(media)"
        } else{
            throw NetworkError.urlBuildingFailed
        }
        
        
        var urlQueryItems = [
            URLQueryItem(name: "api_key", value: apiKey)
        ]
        
        if let searchPhrase {
            urlQueryItems.append(URLQueryItem(name: "query", value: searchPhrase))
        }
        
        guard let url = URL(string: baseURL)?
            .appending(path: path)
            .appending(queryItems: urlQueryItems) else {
            throw NetworkError.urlBuildingFailed
        }
        
        return url
    }
}
