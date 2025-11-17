//
//  FeedViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

class FeedViewModel {
    
    private let firebaseService = FirebaseService.shared
    
    // Feed'deki postlar
    var posts: [Post] = []
    
    // Post'ları getir
    func fetchPosts(completion: @escaping (Result<Void, Error>) -> Void) {
        
        firebaseService.fetchPosts(limit: 20) { [weak self] result in
            switch result {
            case .success(let fetchedPosts):
                self?.posts = fetchedPosts
                completion(.success(()))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Post sayısı (TableView için)
    func numberOfPosts() -> Int {
        return posts.count
    }
    
    // Belirli bir post'u getir
    func post(at index: Int) -> Post? {
        guard index < posts.count else { return nil }
        return posts[index]
    }
    
    
}
