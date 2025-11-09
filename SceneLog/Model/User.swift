//
//  User.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation
import FirebaseFirestore

struct User: Codable, Identifiable {
    @DocumentID var id: String? // Firebase Auth UID ile aynı olacak
    let email: String
    var userName: String
    var profileImageURL: String?
    var bio: String?
    let createdAt: Timestamp
    var watchlist: [Int]
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case userName
        case profileImageURL
        case bio
        case createdAt
        case watchlist
      
    }
    

    
    // İzleme listesinde bu film var mı?
    func isInWatchlist(movieId: Int) -> Bool {
        return watchlist.contains(movieId)
    }
}
