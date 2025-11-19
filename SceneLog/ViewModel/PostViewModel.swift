import Foundation
import FirebaseAuth

class PostViewModel {
    
    var firebaseService: FirebaseServiceProtocol
    var tmdbService: TMDBServiceProtocol


    init(firebaseService: FirebaseServiceProtocol = FirebaseService.shared,
         tmdbService: TMDBServiceProtocol = TMDBService.shared) {
        self.firebaseService = firebaseService
        self.tmdbService = tmdbService
    }
    
    var searchResults: [Movie] = []
    var selectedMovie: Movie?
    
    func searchMovies(query: String, completion: @escaping (Result<Void, Error>) -> Void) {
        guard !query.isEmpty else {
            searchResults = []
            completion(.success(()))
            return
        }
        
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
    
    func createPost(rating: Double, comment: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        guard let movie = selectedMovie else {
            completion(.failure(NSError(domain: "No movie selected", code: 0)))
            return
        }
        
        guard let userId = firebaseService.getCurrentUserId() else {
            let error = NSError(
                domain: "AuthError",
                code: 401,
                userInfo: [NSLocalizedDescriptionKey: "Please login first!"]
            )
            completion(.failure(error))
            return
        }
        
        firebaseService.fetchUser(userId: userId) { [weak self] result in
            switch result {
            case .success(let user):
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
                let defaultError = NSError(
                    domain: "UserError",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "User profile couldn't find"]
                )
                completion(.failure(defaultError))
            }
        }
    }
}
