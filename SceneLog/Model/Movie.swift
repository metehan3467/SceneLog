//
//  Movie.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

// TMDB API'den gelen yanıt (liste halinde filmler)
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

// Film modeli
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
    
    enum CodingKeys: String, CodingKey {
        case id, title, overview, popularity
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case genreIds = "genre_ids"
    }
    
    // Poster URL'ini oluştur (w500 = orta boy poster)
    var posterURL: URL? {
        guard let posterPath = posterPath else { return nil }
        return URL(string: "\(Constants.TMDB.imageBaseURL)/w500\(posterPath)")
    }
    
    // Backdrop URL'ini oluştur (original = tam boyut)
    var backdropURL: URL? {
        guard let backdropPath = backdropPath else { return nil }
        return URL(string: "\(Constants.TMDB.imageBaseURL)/original\(backdropPath)")
    }
    
    // Yıl bilgisini çıkar (örn: "2024-11-10" -> "2024")
    var releaseYear: String? {
        guard let releaseDate = releaseDate else { return nil }
        return String(releaseDate.prefix(4))
    }
}
