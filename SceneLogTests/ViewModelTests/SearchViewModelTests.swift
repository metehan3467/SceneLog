//
//  SearchViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//
import XCTest
@testable import SceneLog



final class SearchViewModelTests: XCTestCase {
    
    var sut: SearchViewModel!
    var mockTMDB: MockTMDBService!
    
    override func setUp() {
        super.setUp()
        mockTMDB = MockTMDBService()
        sut = SearchViewModel(tmdbService: mockTMDB)
    }
    
    override func tearDown() {
        sut = nil
        mockTMDB = nil
        super.tearDown()
    }
    
    func testFetchPopularMovies_Success() {
        let exp = expectation(description: "popular movies")
        
        mockTMDB.mockMovies = [.mock(id: 1, title: "Popular")]
        
        sut.fetchPopularMovies { result in
            switch result {
            case .success:
                XCTAssertEqual(self.sut.popularMovies.count, 1)
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
    
    func testSearchMovies_SetsIsSearching() {
        let exp = expectation(description: "is searching")
        
        mockTMDB.mockMovies = []
        
        sut.searchMovies(query: "test") { _ in
            XCTAssertTrue(self.sut.isSearching)
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
    
    func testNumberOfMovies_WhenSearching() {
        sut.isSearching = true
        sut.searchResults = [.mock(id: 1, title: "A")]
        sut.popularMovies = []
        
        XCTAssertEqual(sut.numberOfMovies(), 1)
    }
}
