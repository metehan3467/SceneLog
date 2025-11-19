//
//  FirebaseServiceProtocol.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//
import Foundation

protocol FirebaseServiceProtocol {

    func signIn(email: String,
                password: String,
                completion: @escaping (Result<String, Error>) -> Void)

    func signUp(email: String,
                password: String,
                userName: String,
                completion: @escaping (Result<String, Error>) -> Void)

    func signOut(completion: @escaping (Result<Void, Error>) -> Void)

    func getCurrentUserId() -> String?

    func fetchUser(userId: String,
                   completion: @escaping (Result<User, Error>) -> Void)

    func fetchPosts(limit: Int,
                    completion: @escaping (Result<[Post], Error>) -> Void)

    func createPost(userId: String,
                    userName: String,
                    userProfileImage: String?,
                    movie: Movie,
                    rating: Double,
                    comment: String,
                    completion: @escaping (Result<String, Error>) -> Void)

    func createUser(userId: String,
                    email: String,
                    userName: String,
                    completion: @escaping (Result<Void, Error>) -> Void)
}

