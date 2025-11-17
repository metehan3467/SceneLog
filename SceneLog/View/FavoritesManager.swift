//
//  FavoritesManager.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 14.11.2025.
//

import Foundation

class FavoritesManager {
    
    static let shared = FavoritesManager()
    private init() {}
    
    // favori filmleri tutan array
    private(set) var favoriteMovies: [Movie] = []
    
    // favorilere ekle
    func addToFavorites(movie: Movie) {
        // zaten varsa ekleme
        if !favoriteMovies.contains(where: { $0.id == movie.id }) {
            favoriteMovies.append(movie)
            print("Film favorilere eklendi: \(movie.title)")
        }
    }
    
    // favorilerden cikar
    func removeFromFavorites(movie: Movie) {
        favoriteMovies.removeAll { $0.id == movie.id }
        print("Film favorilerden çıkarıldı: \(movie.title)")
    }
    
    // film favorilerde mi kontrol et
    func isFavorite(movie: Movie) -> Bool {
        return favoriteMovies.contains(where: { $0.id == movie.id })
    }
    
    // toggle - varsa cikar yoksa ekle
    func toggleFavorite(movie: Movie) {
        if isFavorite(movie: movie) {
            removeFromFavorites(movie: movie)
        } else {
            addToFavorites(movie: movie)
        }
    }
}
