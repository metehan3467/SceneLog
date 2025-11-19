//
//  PostViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//

import XCTest
@testable import SceneLog
import FirebaseCore
extension Movie {
    static func mock(
        id: Int = 1,
        title: String = "Test Movie",
        overview: String = "Test overview",
        posterPath: String? = nil,
        backdropPath: String? = nil,
        releaseDate: String? = nil,
        voteAverage: Double = 8.0,
        voteCount: Int = 100,
        popularity: Double = 10.0
    ) -> Movie {
        let json: [String: Any] = [
            "id": id,
            "title": title,
            "overview": overview,
            "poster_path": posterPath as Any,
            "backdrop_path": backdropPath as Any,
            "release_date": releaseDate as Any,
            "vote_average": voteAverage,
            "vote_count": voteCount,
            "popularity": popularity,
            "genre_ids": [] as [Int],
            "genres": [] as [[String: Any]]
        ]
        
        let data = try! JSONSerialization.data(withJSONObject: json)
        let decoder = JSONDecoder()
        return try! decoder.decode(Movie.self, from: data)
    }
}
final class PostViewModelTests: XCTestCase {

    var sut: PostViewModel!
    var mockFirebase: MockFirebaseService!
    var mockTMDB: MockTMDBService!

    override func setUp() {
        super.setUp()
        mockFirebase = MockFirebaseService()
        mockTMDB = MockTMDBService()
        sut = PostViewModel(firebaseService: mockFirebase, tmdbService: mockTMDB)
    }

    override func tearDown() {
        sut = nil
        mockFirebase = nil
        mockTMDB = nil
        super.tearDown()
    }

    func testSearchMovies_Success() {
        let exp = expectation(description: "search movies")

        mockTMDB.mockMovies = [.mock(id: 1, title: "Interstellar", releaseDate: "2014")]

        sut.searchMovies(query: "inter") { result in
            switch result {
            case .success:
                XCTAssertEqual(self.sut.searchResults.count, 1)
                XCTAssertEqual(self.sut.searchResults.first?.title, "Interstellar")
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }

        waitForExpectations(timeout: 1)
    }
    
    func testSearchMovies_EmptyQuery() {
        let exp = expectation(description: "empty query")
        
        sut.searchMovies(query: "") { result in
            switch result {
            case .success:
                XCTAssertTrue(self.sut.searchResults.isEmpty)
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }

    func testCreatePost_NoSelectedMovie_ShouldFail() {
        let exp = expectation(description: "no movie")
        sut.selectedMovie = nil

        sut.createPost(rating: 8, comment: "nice") { result in
            switch result {
            case .success:
                XCTFail("Should fail without movie")
            case .failure(let error):
                XCTAssertNotNil(error)
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
    
    func testCreatePost_Success() {
        let exp = expectation(description: "create post")
        
        let user = User(
            id: "testUser123",
            email: "test@test.com",
            userName: "TestUser",
            profileImageURL: nil,
            bio: nil,
            createdAt: Timestamp(date: Date()),
            watchlist: []
        )
        
        mockFirebase.mockUser = user
        sut.selectedMovie = .mock(id: 1, title: "Test Movie")
        
        sut.createPost(rating: 8, comment: "Great!") { result in
            switch result {
            case .success(let postId):
                XCTAssertEqual(postId, "post123")
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 2)
    }
}

