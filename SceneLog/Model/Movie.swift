import Foundation

struct TMDBMovieResponse: Codable {
    let page: Int
    let results: [Movie]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

struct CreditsResponse: Codable {
    let id: Int
    let cast: [CastMember]
}

struct CastMember: Codable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, character
        case profilePath = "profile_path"
    }
}

struct GenreResponse: Codable {
    let genres: [Genre]
}

struct Genre: Codable {
    let id: Int
    let name: String
}

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double
    let voteCount: Int
    let popularity: Double
    let genreIds: [Int]?
    let genres: [Genre]?
    
    
    
    enum CodingKeys: String, CodingKey {
        case id, title, overview, popularity, genres
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case genreIds = "genre_ids"
    }
    
    // Computed properties
    var genreNames: String {
        guard let genres = genres else { return "N/A" }
        return genres.prefix(3).map { $0.name }.joined(separator: ", ")
    }
    
    var posterURL: URL? {
        guard let posterPath = posterPath else { return nil }
        return URL(string: "\(Constants.TMDB.imageBaseURL)/w500\(posterPath)")
    }
    
    var backdropURL: URL? {
        guard let backdropPath = backdropPath else { return nil }
        return URL(string: "\(Constants.TMDB.imageBaseURL)/original\(backdropPath)")
    }
    
    var releaseYear: String? {
        guard let releaseDate = releaseDate else { return nil }
        return String(releaseDate.prefix(4))
    }
    
    init(entity: MovieEntity) {
        self.id = Int(entity.movieID)
        self.title = entity.title ?? ""
        self.overview = ""
        self.posterPath = entity.posterPath
        self.backdropPath = nil
        self.releaseDate = entity.releaseYear
        self.voteAverage = 0
        self.voteCount = 0
        self.popularity = 0
        self.genreIds = nil
        self.genres = nil
    }
}
