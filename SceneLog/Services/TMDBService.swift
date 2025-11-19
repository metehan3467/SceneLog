//
//  TMDBService.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//
import Foundation

class TMDBService : TMDBServiceProtocol{
    
    static let shared = TMDBService()
    private init() {}
    
    
    private func performRequest<T: Codable>(
        url: URL,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(NSError(domain: "No data", code: 0)))
                }
                return
            }
            
            
            DispatchQueue.global(qos: .userInitiated).async {
                do {
                    let decoded = try JSONDecoder().decode(T.self, from: data)
                    DispatchQueue.main.async {
                        completion(.success(decoded))
                    }
                } catch {
                    DispatchQueue.main.async {
                        completion(.failure(error))
                    }
                }
            }
        }.resume()
    }
    
   
    func fetchPopularMovies(page: Int = 1, completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.popularMovies)?api_key=\(Constants.TMDB.apiKey)&page=\(page)&language=en-US"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        performRequest(url: url) { (result: Result<TMDBMovieResponse, Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.results))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Search movies
    func searchMovies(query: String, page: Int = 1, completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            completion(.failure(NSError(domain: "Invalid query", code: 0)))
            return
        }
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.searchMovies)?api_key=\(Constants.TMDB.apiKey)&query=\(encodedQuery)&page=\(page)&language=en-US"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        performRequest(url: url) { (result: Result<TMDBMovieResponse, Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.results))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Fetch movie details
    func fetchMovieDetails(movieId: Int, completion: @escaping (Result<Movie, Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.movieDetails)/\(movieId)?api_key=\(Constants.TMDB.apiKey)&language=en-US"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        performRequest(url: url, completion: completion)
    }
    
    // Fetch movie cast
    func fetchMovieCast(movieId: Int, completion: @escaping (Result<[CastMember], Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.movieDetails)/\(movieId)/credits?api_key=\(Constants.TMDB.apiKey)&language=en-US"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        performRequest(url: url) { (result: Result<CreditsResponse, Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.cast))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    // Fetch top rated movies
    func fetchTopRatedMovies(page: Int = 1, completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.topRatedMovies)?api_key=\(Constants.TMDB.apiKey)&page=\(page)&language=en-US"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        performRequest(url: url) { (result: Result<TMDBMovieResponse, Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.results))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
