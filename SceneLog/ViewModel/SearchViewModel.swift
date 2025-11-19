//
//  SearchViewModel.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

class SearchViewModel {
    
    var tmdbService: TMDBServiceProtocol

    init(tmdbService: TMDBServiceProtocol = TMDBService.shared) {
        self.tmdbService = tmdbService
    }
    
    var popularMovies: [Movie] = []
    var topRatedMovies: [Movie] = []
    var searchResults: [Movie] = []
    
    // Are we showing search results or popular list?
    var isSearching = false
    
    // Fetch popular movies
    func fetchPopularMovies(completion: @escaping (Result<Void, Error>) -> Void) {
        tmdbService.fetchPopularMovies(page: 1) { [weak self] result in
            switch result {
            case .success(let movies):
                self?.popularMovies = movies
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    // Fetch top-rated movies
    func fetchTopRatedMovies(completion: @escaping (Result<Void, Error>) -> Void) {
        tmdbService.fetchTopRatedMovies(page: 1) { [weak self] result in
            switch result {
            case .success(let movies):
                self?.topRatedMovies = movies
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    // Search movies
    func searchMovies(query: String, completion: @escaping (Result<Void, Error>) -> Void) {

        guard !query.isEmpty else {
            isSearching = false
            completion(.success(()))
            return
        }

        isSearching = true

        tmdbService.searchMovies(query: query, page: 1) { [weak self] result in
            switch result {
            case .success(let movies):
                self?.searchResults = movies
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    // Number of movies (for CollectionView)
    func numberOfMovies() -> Int {
        return isSearching ? searchResults.count : popularMovies.count
    }
    
    // Get a specific movie by index
    func movie(at index: Int) -> Movie? {
        let movies = isSearching ? searchResults : popularMovies
        guard index < movies.count else { return nil }
        return movies[index]
    }
}
