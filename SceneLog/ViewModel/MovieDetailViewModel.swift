//
//  MovieDetailViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//
import Foundation

class MovieDetailViewModel {
    
    private let tmdbService = TMDBService.shared
    private let firebaseService = FirebaseService.shared
    
    var movie: Movie?
    var cast: [CastMember] = [] 
    
    // Film detayını getir
    func fetchMovieDetails(movieId: Int, completion: @escaping (Result<Void, Error>) -> Void) {
        
        tmdbService.fetchMovieDetails(movieId: movieId) { [weak self] result in
            switch result {
            case .success(let movie):
                self?.movie = movie
                completion(.success(()))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    // Cast detayını getir
   func fetchMovieCast(movieId: Int, completion: @escaping (Result<Void, Error>) -> Void) {
        
       tmdbService.fetchMovieCast(movieId: movieId) { [weak self] result in
           switch result {
           case.success(let cast):
               self?.cast = cast
               completion(.success(()))
           case .failure(let error):
               completion(.failure(error))
           }
       }
        
    }
    
    // Watchlist'e ekle/çıkar (şimdilik boş, sonra implement ederiz)
    func toggleWatchlist(userId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        // TODO: Firestore'da user'ın watchlist'ini güncelle
        completion(.success(()))
    }
}
