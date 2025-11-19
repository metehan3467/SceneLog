//
//  TMDBServiceProtocol.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 19.11.2025.
//

import Foundation

protocol TMDBServiceProtocol {
    func fetchPopularMovies(page: Int,
                            completion: @escaping (Result<[Movie], Error>) -> Void)

    func fetchTopRatedMovies(page: Int,
                             completion: @escaping (Result<[Movie], Error>) -> Void)

    func searchMovies(query: String,
                      page: Int,
                      completion: @escaping (Result<[Movie], Error>) -> Void)

    func fetchMovieDetails(movieId: Int,
                           completion: @escaping (Result<Movie, Error>) -> Void)

    func fetchMovieCast(movieId: Int,
                        completion: @escaping (Result<[CastMember], Error>) -> Void)
}

