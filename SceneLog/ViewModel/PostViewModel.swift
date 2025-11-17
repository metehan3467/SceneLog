//
//  PostViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//



import Foundation
import FirebaseAuth

class PostViewModel {
    
    private let tmdbService = TMDBService.shared
    private let firebaseService = FirebaseService.shared
    
    var searchResults: [Movie] = []
    var selectedMovie: Movie?
    
    // Film ara
    func searchMovies(query: String, completion: @escaping (Result<Void, Error>) -> Void) {
        guard !query.isEmpty else {
            searchResults = []
            completion(.success(()))
            return
        }
        
        tmdbService.searchMovies(query: query) { [weak self] result in
            switch result {
            case .success(let movies):
                self?.searchResults = movies
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Post oluştur
    func createPost(rating: Double, comment: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        guard let movie = selectedMovie else {
            completion(.failure(NSError(domain: "No movie selected", code: 0)))
            return
        }
        
        guard let userId = firebaseService.getCurrentUserId() else {
            let error = NSError(
                domain: "AuthError",
                code: 401,
                userInfo: [NSLocalizedDescriptionKey: "Lütfen önce giriş yapın"]
            )
            completion(.failure(error))
            return
        }
        
        print("🔍 User ID: \(userId)")
        
        // Önce user bilgilerini çek
        firebaseService.fetchUser(userId: userId) { [weak self] result in
            switch result {
            case .success(let user):
                print("✅ User bulundu: \(user.userName)")
                
                let googleName = Auth.auth().currentUser?.displayName ?? user.userName
                self?.firebaseService.createPost(
                    userId: userId,
                    userName: googleName,
                    userProfileImage: user.profileImageURL,
                    movie: movie,
                    rating: rating,
                    comment: comment
                ) { postResult in
                    completion(postResult)
                }
                
            case .failure(let error):
                print("❌ User bulunamadı: \(error.localizedDescription)")
                
                // Eğer user bulunamazsa, default değerlerle oluştur
                let defaultError = NSError(
                    domain: "UserError",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "Kullanıcı profili bulunamadı. Lütfen profil ayarlarınızı tamamlayın."]
                )
                completion(.failure(defaultError))
            }
        }
    }
}
