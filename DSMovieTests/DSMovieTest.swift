//
//  DSMovieTest.swift
//  DSMovieTests
//
//  Created by Dilshod Sobirov on 02/09/2026.
//

import XCTest
@testable import DSMovie

final class TitleDecodingTests: XCTestCase {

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
        XCTAssertNil(title.name)
    }

    func testTitleDecodesMissingOptionalFields() throws {
        let json = """
        {
          "id": 2,
          "title": "Test Movie"
        }
        """.data(using: .utf8)!

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        let title = try decoder.decode(Title.self, from: json)

        XCTAssertEqual(title.id, 2)
        XCTAssertEqual(title.title, "Test Movie")
        XCTAssertNil(title.overview)
        XCTAssertNil(title.posterPath)
    }

    func testTitleThrowsForInvalidJSON() {
        let json = Data("{ invalid json }".utf8)

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        XCTAssertThrowsError(try decoder.decode(Title.self, from: json)) { error in
            XCTAssertTrue(error is DecodingError)
        }
    }
}
