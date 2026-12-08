//
//  DataFetcherTests.swift
//  DSMovieTests
//
//  Created by Dilshod Sobirov on 02/09/2026.
//

import Foundation
import XCTest
@testable import DSMovie

final class DataFetcherTests: XCTestCase {

    override func tearDown() {
        TestURLProtocol.requestHandler = nil
        super.tearDown()
    }

    private func makeFetcher() -> DataFetcher {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [TestURLProtocol.self]

        let session = URLSession(configuration: configuration)
        return DataFetcher(session: session)
    }

    private func assertHTTPStatusFails(_ statusCode: Int) async {
        let url = URL(string: "https://example.com/titles")!

        TestURLProtocol.requestHandler = { _ in
            let response = HTTPURLResponse(
                url: url,
                statusCode: statusCode,
                httpVersion: nil,
                headerFields: nil
            )!

            return (response, Data())
        }

        do {
            let _: TMDBAPIObject = try await makeFetcher().fetchAndDecode(
                url: url,
                type: TMDBAPIObject.self
            )

            XCTFail("Expected an HTTP error for status code \(statusCode).")
        } catch let error as NetworkError {
            if case .badURLResponse = error {
                // Expected result
            } else {
                XCTFail("Expected badURLResponse, but received \(error).")
            }
        } catch {
            XCTFail("Unexpected error: \(error).")
        }
    }

    func testFetchAndDecodeThrowsForHTTP401() async {
        await assertHTTPStatusFails(401)
    }

    func testFetchAndDecodeThrowsForHTTP404() async {
        await assertHTTPStatusFails(404)
    }

    func testFetchAndDecodeThrowsForHTTP500() async {
        await assertHTTPStatusFails(500)
    }

    func testFetchAndDecodeReturnsTitlesForValidResponse() async throws {
        let url = URL(string: "https://example.com/titles")!

        let json = """
        {
          "results": [
            {
              "id": 10,
              "title": "Inception",
              "overview": "A test movie",
              "poster_path": "/inception.jpg"
            }
          ]
        }
        """.data(using: .utf8)!

        TestURLProtocol.requestHandler = { _ in
            let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: ["Content-Type": "application/json"]
            )!

            return (response, json)
        }

        let response = try await makeFetcher().fetchAndDecode(
            url: url,
            type: TMDBAPIObject.self
        )

        XCTAssertEqual(response.results.count, 1)
        XCTAssertEqual(response.results.first?.id, 10)
        XCTAssertEqual(response.results.first?.title, "Inception")
    }

    func testFetchAndDecodeThrowsForInvalidJSONResponse() async {
        let url = URL(string: "https://example.com/titles")!
        let invalidJSON = Data("{ invalid json }".utf8)

        TestURLProtocol.requestHandler = { _ in
            let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: ["Content-Type": "application/json"]
            )!

            return (response, invalidJSON)
        }

        do {
            let _: TMDBAPIObject = try await makeFetcher().fetchAndDecode(
                url: url,
                type: TMDBAPIObject.self
            )

            XCTFail("Expected JSON decoding to fail.")
        } catch is DecodingError {
            // Expected result
        } catch {
            XCTFail("Expected a DecodingError, but received \(error).")
        }
    }
}
