import Foundation
@testable import SceneLog

// Protocol'e conform olmalı!
class MockTMDBService: TMDBServiceProtocol {

    var mockMovies: [Movie] = []
    var mockCast: [CastMember] = []
    var mockMovieDetail: Movie?
    var shouldFail = false

    func fetchPopularMovies(page: Int = 1,
                            completion: @escaping (Result<[Movie], Error>) -> Void) {
        if shouldFail {
            completion(.failure(NSError(domain: "Error", code: 1)))
        } else {
            completion(.success(mockMovies))
        }
    }

    func fetchTopRatedMovies(page: Int = 1,
                             completion: @escaping (Result<[Movie], Error>) -> Void) {
        if shouldFail {
            completion(.failure(NSError(domain: "Error", code: 1)))
        } else {
            completion(.success(mockMovies))
        }
    }

    func searchMovies(query: String,
                      page: Int = 1,
                      completion: @escaping (Result<[Movie], Error>) -> Void) {
        if shouldFail {
            completion(.failure(NSError(domain: "Error", code: 1)))
        } else {
            completion(.success(mockMovies))
        }
    }

    func fetchMovieDetails(movieId: Int,
                           completion: @escaping (Result<Movie, Error>) -> Void) {
        if shouldFail {
            completion(.failure(NSError(domain: "Error", code: 1)))
        } else if let movie = mockMovieDetail {
            completion(.success(movie))
        } else {
            completion(.failure(NSError(domain: "No mock movie", code: 2)))
        }
    }

    func fetchMovieCast(movieId: Int,
                        completion: @escaping (Result<[CastMember], Error>) -> Void) {
        if shouldFail {
            completion(.failure(NSError(domain: "Error", code: 1)))
        } else {
            completion(.success(mockCast))
        }
    }
}
