import Foundation

class MovieDetailViewModel {
    
    var firebaseService: FirebaseServiceProtocol
    var tmdbService: TMDBServiceProtocol

    // Tek init
    init(firebaseService: FirebaseServiceProtocol = FirebaseService.shared,
         tmdbService: TMDBServiceProtocol = TMDBService.shared) {
        self.firebaseService = firebaseService
        self.tmdbService = tmdbService
    }
    
    var movie: Movie?
    var cast: [CastMember] = []
    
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
    
    func fetchMovieCast(movieId: Int, completion: @escaping (Result<Void, Error>) -> Void) {
        tmdbService.fetchMovieCast(movieId: movieId) { [weak self] result in
            switch result {
            case .success(let cast):
                self?.cast = cast
                completion(.success(()))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func toggleWatchlist(userId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        // TODO: Implement
        completion(.success(()))
    }
}
