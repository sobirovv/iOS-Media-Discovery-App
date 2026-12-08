//
//  Title.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 28/12/2025.
//

import SwiftData

struct TMDBAPIObject: Decodable {
    var results: [Title] = []
}

@Model
class Title: Decodable, Identifiable, Hashable { // decodable- allows us title to be created from external data source
    @Attribute(.unique) var id: Int?
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
    
    init(id: Int? = nil, title: String? = nil, name: String? = nil, overview: String? = nil, posterPath: String? = nil) {
        self.id = id
        self.title = title
        self.name = name
        self.overview = overview
        self.posterPath = posterPath
    }
    
    enum CodingKeys: CodingKey {
        case id
        case title
        case name
        case overview
        case posterPath
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(Int.self, forKey: .id)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        overview = try container.decodeIfPresent(String.self, forKey: .overview)
        posterPath = try container.decodeIfPresent(String.self, forKey: .posterPath)
    }
    
    static var previewTitles = [
        Title(id: 1,
              title: "The Odyssey",
              name: "The Odyssey",
              overview: "A movie about the Odyssey",
              posterPath: Constants.testTitleURL),
        Title(id: 2,
              title: "Inception",
              name: "Inception",
              overview: "A movie about Inception",
              posterPath: Constants.testTitleURL2),
        Title(id: 3,
              title: "The Prestige",
              name: "The Prestige",
              overview: "A movie about The Prestige",
              posterPath: Constants.testTitleURL3)
    ]
}
