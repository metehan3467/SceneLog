//
//  MovieDetailViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//

import XCTest
@testable import SceneLog
final class MovieDetailViewModelTests: XCTestCase {
    
    var sut: MovieDetailViewModel!
    var mockFirebase: MockFirebaseService!
    var mockTMDB: MockTMDBService!
    
    override func setUp() {
        super.setUp()
        mockFirebase = MockFirebaseService()
        mockTMDB = MockTMDBService()
        sut = MovieDetailViewModel(firebaseService: mockFirebase, tmdbService: mockTMDB)
    }
    
    override func tearDown() {
        sut = nil
        mockFirebase = nil
        mockTMDB = nil
        super.tearDown()
    }
    
    func testFetchMovieDetails_Success() {
        let exp = expectation(description: "movie details")
        
        mockTMDB.mockMovieDetail = .mock(id: 123, title: "Detail Test", overview: "Test overview")
        
        sut.fetchMovieDetails(movieId: 123) { result in
            switch result {
            case .success:
                XCTAssertNotNil(self.sut.movie)
                XCTAssertEqual(self.sut.movie?.title, "Detail Test")
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
    
    func testFetchMovieCast_Success() {
        let exp = expectation(description: "movie cast")
        
        let mockCast = CastMember(
            id: 1,
            name: "Actor Name",
            character: "Character",
            profilePath: nil
        )
        
        mockTMDB.mockCast = [mockCast]
        
        sut.fetchMovieCast(movieId: 123) { result in
            switch result {
            case .success:
                XCTAssertEqual(self.sut.cast.count, 1)
                XCTAssertEqual(self.sut.cast.first?.name, "Actor Name")
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
}
