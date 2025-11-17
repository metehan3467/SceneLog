//
//  AuthViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//
import Foundation
import Combine

class AuthViewModel {
    
    private let firebaseService = FirebaseService.shared
    
   
    var isLoading = false
    var errorMessage: String?
    

    func signIn(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
   
        if email.isEmpty || password.isEmpty {
            let error = NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Email/Password boş olamaz"])
            completion(.failure(error))
            return
        }
        
        isLoading = true
        
        firebaseService.signIn(email: email, password: password) { [weak self] result in
            self?.isLoading = false
            completion(result)
        }
    }
    
    // Sign Up işlemi
    func signUp(email: String, password: String, userName: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        if email.isEmpty || password.isEmpty || userName.isEmpty {
            let error = NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Tüm alanlar doldurulmalı"])
            completion(.failure(error))
            return
        }
        
        if password.count < 6 {
            let error = NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Şifre en az 6 karakter olmalı"])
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
    
    // Şu anki kullanıcı ID'si
    func getCurrentUserId() -> String? {
        return firebaseService.getCurrentUserId()
    }
}

