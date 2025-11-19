//
//  AuthViewModelTests.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//

import XCTest
@testable import SceneLog

final class AuthViewModelTests: XCTestCase {

    var sut: AuthViewModel!
    var mockFirebase: MockFirebaseService!

    override func setUp() {
        mockFirebase = MockFirebaseService()
        sut = AuthViewModel(firebaseService: mockFirebase)

    }

    func testSignIn_Success() {
        let exp = expectation(description: "sign in")

        sut.signIn(email: "a@a.com", password: "123456") { result in
            if case .success(let userId) = result {
                XCTAssertEqual(userId, "signedInUser")
            } else {
                XCTFail()
            }
            exp.fulfill()
        }

        waitForExpectations(timeout: 1)
    }

    func testSignIn_EmptyFields_ShouldFail() {
        sut.signIn(email: "", password: "") { result in
            if case .failure(_) = result { } else { XCTFail() }
        }
    }

    func testSignUp_TooShortPassword_ShouldFail() {
        sut.signUp(email: "a@a.com", password: "12", userName: "test") { result in
            if case .failure(_) = result {} else { XCTFail() }
        }
    }
}
