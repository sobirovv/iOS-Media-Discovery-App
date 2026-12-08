//
//  SwiftDataPersistenceTests.swift
//  DSMovieTests
//
//  Created by Dilshod Sobirov on 02/09/2026.
//

import XCTest
import SwiftData
@testable import DSMovie

final class SwiftDataPersistenceTests: XCTestCase {

    private var container: ModelContainer!
    private var context: ModelContext!

    override func setUpWithError() throws {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)

        container = try ModelContainer(
            for: Title.self,
            configurations: configuration
        )

        context = ModelContext(container)
    }

    override func tearDown() {
        context = nil
        container = nil
        super.tearDown()
    }

    func testSaveFetchAndDeleteTitle() throws {
        let title = Title(
            id: 99,
            title: "Inception",
            overview: "A test movie",
            posterPath: "/inception.jpg"
        )

        context.insert(title)
        try context.save()

        var savedTitles = try context.fetch(FetchDescriptor<Title>())

        XCTAssertEqual(savedTitles.count, 1)
        XCTAssertEqual(savedTitles.first?.id, 99)
        XCTAssertEqual(savedTitles.first?.title, "Inception")

        context.delete(title)
        try context.save()

        savedTitles = try context.fetch(FetchDescriptor<Title>())

        XCTAssertTrue(savedTitles.isEmpty)
    }
}
