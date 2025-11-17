//
//  Constants.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation

struct Constants {
    
    // TMDB API
    struct TMDB {
        static let apiKey = "42fc087eeb8b6934984b5e9772e1dab8"
        static let baseURL = "https://api.themoviedb.org/3"
        static let imageBaseURL = "https://image.tmdb.org/t/p"
        
        
        static let popularMovies = "/movie/popular"
        static let searchMovies = "/search/movie"
        static let movieDetails = "/movie"
        static let topRatedMovies = "/movie/top_rated"
    }
    
    
    struct Firebase {
        static let users = "users"
        static let posts = "posts"
    }
}
