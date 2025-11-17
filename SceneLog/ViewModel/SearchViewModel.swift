//
//  SearchViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

class SearchViewModel {
    
    private let tmdbService = TMDBService.shared
    
    
    var popularMovies: [Movie] = []
    
    var topRatedMovies: [Movie] = []

    var searchResults: [Movie] = []
    
    // Hangi listeyi gösteriyoruz? (popular vs search)
    var isSearching = false
    
    // Popular filmleri getir
    func fetchPopularMovies(completion: @escaping (Result<Void, Error>) -> Void) {
        
        tmdbService.fetchPopularMovies { [weak self] result in
            switch result {
            case .success(let movies):
                self?.popularMovies = movies
                completion(.success(()))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    func fetchTopRatedMovies(completion: @escaping (Result<Void, Error>) -> Void) {
        
        tmdbService.fetchTopRatedMovies { [weak self] result in
            switch result {
            case .success(let movies):
                self?.topRatedMovies = movies
                completion(.success(()))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Film ara
    func searchMovies(query: String, completion: @escaping (Result<Void, Error>) -> Void) {
        
        guard !query.isEmpty else {
            isSearching = false
            completion(.success(()))
            return
        }
        
        isSearching = true
        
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
    
    // Film sayısı (CollectionView için)
    func numberOfMovies() -> Int {
        return isSearching ? searchResults.count : popularMovies.count
    }
    
    // Belirli bir filmi getir
    func movie(at index: Int) -> Movie? {
        let movies = isSearching ? searchResults : popularMovies
        guard index < movies.count else { return nil }
        return movies[index]
    }
}
