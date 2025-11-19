//
//  FeedViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

class FeedViewModel {
    
    var firebaseService: FirebaseServiceProtocol
    init(firebaseService: FirebaseServiceProtocol = FirebaseService.shared) {
        self.firebaseService = firebaseService
    }
    
 
    var posts: [Post] = []
    
  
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

    func numberOfPosts() -> Int {
        return posts.count
    }
    
    // Get a specific post at index
    func post(at index: Int) -> Post? {
        guard index < posts.count else { return nil }
        return posts[index]
    }
}
