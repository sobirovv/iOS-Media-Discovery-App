//
//  YoutubeSearchResponse.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 27/07/2026.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties?
}

struct IdProperties: Codable {
    let videoId: String?
}
