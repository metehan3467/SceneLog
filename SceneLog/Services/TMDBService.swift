//
//  TMDBService.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//
import Foundation

class TMDBService {
    
    static let shared = TMDBService()
    private init() {}
    
   
    func fetchPopularMovies(page: Int = 1, completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.popularMovies)?api_key=\(Constants.TMDB.apiKey)&page=\(page)&language=tr-TR"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
       
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }
            
            
            do {
                let response = try JSONDecoder().decode(TMDBMovieResponse.self, from: data)
                completion(.success(response.results))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
    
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
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }
            
            do {
                let response = try JSONDecoder().decode(TMDBMovieResponse.self, from: data)
                completion(.success(response.results))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
    
  
    func fetchMovieDetails(movieId: Int, completion: @escaping (Result<Movie, Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.movieDetails)/\(movieId)?api_key=\(Constants.TMDB.apiKey)&language=tr-TR"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }
            
            do {
                let movie = try JSONDecoder().decode(Movie.self, from: data)
                completion(.success(movie))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
    func fetchMovieCast(movieId: Int, completion: @escaping (Result<[CastMember], Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.movieDetails)/\(movieId)/credits?api_key=\(Constants.TMDB.apiKey)&language=tr-TR"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }
            
            do {
                let response = try JSONDecoder().decode(CreditsResponse.self, from: data)
                completion(.success(response.cast))
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
    func fetchTopRatedMovies(page: Int = 1, completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        let urlString = "\(Constants.TMDB.baseURL)\(Constants.TMDB.topRatedMovies)?api_key=\(Constants.TMDB.apiKey)&page=\(page)&language=en-US"

        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }

            do {
                let response = try JSONDecoder().decode(TMDBMovieResponse.self, from: data)
                completion(.success(response.results))
            } catch {
                completion(.failure(error))
            }

        }.resume()
    }

}
