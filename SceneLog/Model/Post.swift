//
//  Post.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//


import Foundation
import FirebaseFirestore

struct Post: Codable, Identifiable {
    @DocumentID var id: String? 
    let userId: String
    let userName: String
    let userProfileImage: String?
    let movieId: Int
    let movieTitle: String
    let moviePoster: String?
    let movieBackdrop: String?
    let rating: Double // 0.0 - 10.0 arası
    let comment: String
    let timestamp: Timestamp
   
    
    enum CodingKeys: String, CodingKey {
        case id
        case userId
        case userName
        case userProfileImage
        case movieId
        case movieTitle
        case moviePoster
        case rating
        case comment
        case timestamp
        case movieBackdrop
    }
    
    
    var createdDate: Date {
        return timestamp.dateValue()
    }
    
    
    var timeAgo: String {
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.minute, .hour, .day], from: createdDate, to: now)
        
        if let day = components.day, day > 0 {
            return day == 1 ? "1 gün önce" : "\(day) gün önce"
        } else if let hour = components.hour, hour > 0 {
            return hour == 1 ? "1 saat önce" : "\(hour) saat önce"
        } else if let minute = components.minute, minute > 0 {
            return minute == 1 ? "1 dakika önce" : "\(minute) dakika önce"
        } else {
            return "Şimdi"
        }
    }
    
    
}
