//
//  DSMovieTests.swift
//  DSMovieTests
//
//  Created by Dilshod Sobirov on 02/09/2026.
//

import XCTest
@testable import DSMovie

final class DSMovieTests: XCTestCase {

    func testTitleDecodesMovieJSON() throws {
        let json = """
        {
          "id": 1,
          "title": "Inception",
          "overview": "A test movie",
          "poster_path": "/poster.jpg"
        }
        """.data(using: .utf8)!

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        let title = try decoder.decode(Title.self, from: json)

        XCTAssertEqual(title.id, 1)
        XCTAssertEqual(title.title, "Inception")
        XCTAssertEqual(title.overview, "A test movie")
        XCTAssertEqual(title.posterPath, "/poster.jpg")
    }
}
