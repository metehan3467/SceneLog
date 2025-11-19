//
//  AuthViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//
import Foundation
import Combine

class AuthViewModel {
    
    var firebaseService: FirebaseServiceProtocol
    init(firebaseService: FirebaseServiceProtocol = FirebaseService.shared) {
        self.firebaseService = firebaseService
    }

    var isLoading = false
    var errorMessage: String?

    func signIn(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {

        if email.isEmpty || password.isEmpty {
            let error = NSError(domain: "", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Email/Password cannot be empty"
            ])
            completion(.failure(error))
            return
        }
        
        isLoading = true
        
        firebaseService.signIn(email: email, password: password) { [weak self] result in
            self?.isLoading = false
            completion(result)
        }
    }
    
    // Sign Up
    func signUp(email: String, password: String, userName: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        if email.isEmpty || password.isEmpty || userName.isEmpty {
            let error = NSError(domain: "", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "All fields must be filled"
            ])
            completion(.failure(error))
            return
        }
        
        if password.count < 6 {
            let error = NSError(domain: "", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Password must be at least 6 characters"
            ])
            completion(.failure(error))
            return
        }
        
        isLoading = true
        
        firebaseService.signUp(email: email, password: password, userName: userName) { [weak self] result in
            self?.isLoading = false
            completion(result)
        }
    }
    
    // Logout
    func signOut(completion: @escaping (Result<Void, Error>) -> Void) {
        firebaseService.signOut(completion: completion)
    }
    
    // Current user ID
    func getCurrentUserId() -> String? {
        return firebaseService.getCurrentUserId()
    }
}
