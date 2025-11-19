//
//  MockFirebaseService.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//

import Foundation
@testable import SceneLog

class MockFirebaseService : FirebaseServiceProtocol {

    var mockUser: User?
    var mockPosts: [Post] = []
    var mockUserId: String? = "testUser123"
    var shouldFail = false

    func signIn(email: String, password: String,
                completion: @escaping (Result<String, Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "LoginError", code: 1))) :
            completion(.success("signedInUser"))
    }

    func signUp(email: String, password: String, userName: String,
                completion: @escaping (Result<String, Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "SignupError", code: 1))) :
            completion(.success("newUser"))
    }

    func signOut(completion: @escaping (Result<Void, Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "SignOut", code: 1))) :
            completion(.success(()))
    }

    func getCurrentUserId() -> String? {
        return mockUserId
    }

    func fetchUser(userId: String,
                   completion: @escaping (Result<User, Error>) -> Void) {
        if shouldFail || mockUser == nil {
            completion(.failure(NSError(domain: "UserError", code: 1)))
        } else {
            completion(.success(mockUser!))
        }
    }

    func fetchPosts(limit: Int,
                    completion: @escaping (Result<[Post], Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "FetchPosts", code: 1))) :
            completion(.success(mockPosts))
    }

    func createPost(userId: String, userName: String, userProfileImage: String?,
                    movie: Movie, rating: Double, comment: String,
                    completion: @escaping (Result<String, Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "CreatePost", code: 1))) :
            completion(.success("post123"))
    }

    func createUser(userId: String, email: String, userName: String,
                    completion: @escaping (Result<Void, Error>) -> Void) {
        shouldFail ?
            completion(.failure(NSError(domain: "CreateUser", code: 1))) :
            completion(.success(()))
    }
}
