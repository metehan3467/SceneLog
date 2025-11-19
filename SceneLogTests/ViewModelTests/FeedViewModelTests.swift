//
//  FeedViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//
import XCTest
@testable import SceneLog
import FirebaseCore

final class FeedViewModelTests: XCTestCase {
    
    var sut: FeedViewModel!
    var mockFirebase: MockFirebaseService!
    
    override func setUp() {
        super.setUp()
        mockFirebase = MockFirebaseService()
        sut = FeedViewModel(firebaseService: mockFirebase)
    }
    
    override func tearDown() {
        sut = nil
        mockFirebase = nil
        super.tearDown()
    }
    
    func testFetchPosts_Success() {
        let exp = expectation(description: "fetch posts")
        
        let mockPost = Post(
            id: "post1",
            userId: "user1",
            userName: "Test User",
            userProfileImage: nil,
            movieId: 123,
            movieTitle: "Test Movie",
            moviePoster: nil,
            movieBackdrop: nil,
            rating: 8.5,
            comment: "Great!",
            timestamp: Timestamp(date: Date())
        )
        
        mockFirebase.mockPosts = [mockPost]
        
        sut.fetchPosts { result in
            switch result {
            case .success:
                XCTAssertEqual(self.sut.posts.count, 1)
                XCTAssertEqual(self.sut.posts.first?.movieTitle, "Test Movie")
            case .failure:
                XCTFail("Should succeed")
            }
            exp.fulfill()
        }
        
        waitForExpectations(timeout: 1)
    }
    
    func testNumberOfPosts() {
        sut.posts = [
            Post(id: "1", userId: "u1", userName: "User1", userProfileImage: nil,
                 movieId: 1, movieTitle: "Movie1", moviePoster: nil, movieBackdrop: nil,
                 rating: 8, comment: "Good", timestamp: Timestamp(date: Date()))
        ]
        
        XCTAssertEqual(sut.numberOfPosts(), 1)
    }
    
    func testPostAtIndex() {
        let mockPost = Post(
            id: "1", userId: "u1", userName: "User1", userProfileImage: nil,
            movieId: 1, movieTitle: "Test", moviePoster: nil, movieBackdrop: nil,
            rating: 8, comment: "Nice", timestamp: Timestamp(date: Date())
        )
        sut.posts = [mockPost]
        
        let post = sut.post(at: 0)
        XCTAssertNotNil(post)
        XCTAssertEqual(post?.movieTitle, "Test")
    }
}
