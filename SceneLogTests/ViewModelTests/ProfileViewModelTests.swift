//
//  ProfileViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//
import XCTest
@testable import SceneLog
import FirebaseCore


final class ProfileViewModelTests: XCTestCase {
    
    var sut: ProfileViewModel!
    var mockFirebase: MockFirebaseService!
    
    override func setUp() {
        super.setUp()
        mockFirebase = MockFirebaseService()
        sut = ProfileViewModel(firebaseService: mockFirebase)
    }
    
    override func tearDown() {
        sut = nil
        mockFirebase = nil
        super.tearDown()
    }
    
    func testLoadUser_Success() {
        let exp = expectation(description: "load user")
        
        let mockUser = User(
            id: "testUser123",
            email: "test@test.com",
            userName: "TestUser",
            profileImageURL: nil,
            bio: "Test bio",
            createdAt: Timestamp(date: Date()),
            watchlist: []
        )
        
        mockFirebase.mockUser = mockUser
        
        sut.onUserLoaded = {
            XCTAssertNotNil(self.sut.user)
            XCTAssertEqual(self.sut.user?.userName, "TestUser")
            exp.fulfill()
        }
        
        sut.loadUser()
        
        waitForExpectations(timeout: 1)
    }
    
    func testDisplayName_ReturnsUserName() {
        let exp = expectation(description: "display name")
        
        let mockUser = User(
            id: "test",
            email: "test@test.com",
            userName: "TestUser",
            profileImageURL: nil,
            bio: nil,
            createdAt: Timestamp(date: Date()),
            watchlist: []
        )
        
        mockFirebase.mockUser = mockUser
        
        sut.onUserLoaded = {
            // User yüklendikten sonra test et
            XCTAssertEqual(self.sut.displayName, "TestUser")
            exp.fulfill()
        }
        
        sut.loadUser()
        
        waitForExpectations(timeout: 1)
    }
}
