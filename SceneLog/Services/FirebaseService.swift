//
//  Untitled.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 10.11.2025.
//

import Foundation
import Firebase
import FirebaseAuth
import FirebaseFirestore

class FirebaseService {
    
    static let shared = FirebaseService()
    private init() {}
    
    let db = Firestore.firestore()
    
    
    
    // Yeni kullanıcı oluştur (Sign Up sonrası)
    func createUser(userId: String, email: String, userName: String, completion: @escaping (Result<Void, Error>) -> Void) {
        
        let user = User(
            id: userId,
            email: email,
            userName: userName,
            profileImageURL: nil,
            bio: nil,
            createdAt: Timestamp(date: Date()),
            watchlist: []
           
        )
        
        do {
            try db.collection(Constants.Firebase.users).document(userId).setData(from: user) { error in
                if let error = error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        } catch {
            completion(.failure(error))
        }
    }
    
    // Kullanıcı bilgilerini getir
    func fetchUser(userId: String, completion: @escaping (Result<User, Error>) -> Void) {
        
        db.collection(Constants.Firebase.users).document(userId).getDocument { snapshot, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let snapshot = snapshot, snapshot.exists else {
                completion(.failure(NSError(domain: "User not found", code: 404)))
                return
            }
            
            do {
                let user = try snapshot.data(as: User.self)
                completion(.success(user))
            } catch {
                completion(.failure(error))
            }
        }
    }
    
    // MARK: - Post Operations
    
    // Yeni post oluştur
    func createPost(userId: String, userName: String, userProfileImage: String?, movie: Movie, rating: Double, comment: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        let post = Post(
            id: nil, // Firestore otomatik oluşturacak
            userId: userId,
            userName: userName,
            userProfileImage: userProfileImage,
            movieId: movie.id,
            movieTitle: movie.title,
            moviePoster: movie.posterPath,
            rating: rating,
            comment: comment,
            timestamp: Timestamp(date: Date()),
            likes: []
        )
        
        var ref: DocumentReference? 
          
          do {
              ref = try db.collection(Constants.Firebase.posts).addDocument(from: post) { error in
                  if let error = error {
                      completion(.failure(error))
                  } else if let documentId = ref?.documentID {
                      completion(.success(documentId))
                  }
              }
          } catch {
              completion(.failure(error))
          }
    }
    
    // Feed'deki tüm postları getir (timestamp'e göre sıralı)
    func fetchPosts(limit: Int = 20, completion: @escaping (Result<[Post], Error>) -> Void) {
        
        db.collection(Constants.Firebase.posts)
            .order(by: "timestamp", descending: true) // En yeni önce
            .limit(to: limit)
            .getDocuments { snapshot, error in
                
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    completion(.failure(NSError(domain: "No documents", code: 0)))
                    return
                }
                
                let posts = documents.compactMap { doc -> Post? in
                    try? doc.data(as: Post.self)
                }
                
                completion(.success(posts))
            }
    }
    
    // Belirli bir kullanıcının postlarını getir
    func fetchUserPosts(userId: String, completion: @escaping (Result<[Post], Error>) -> Void) {
        
        db.collection(Constants.Firebase.posts)
            .whereField("userId", isEqualTo: userId)
            .order(by: "timestamp", descending: true)
            .getDocuments { snapshot, error in
                
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    completion(.failure(NSError(domain: "No documents", code: 0)))
                    return
                }
                
                let posts = documents.compactMap { doc -> Post? in
                    try? doc.data(as: Post.self)
                }
                
                completion(.success(posts))
            }
    }
    
    // Post'a like/unlike
    func toggleLike(postId: String, userId: String, completion: @escaping (Result<Void, Error>) -> Void) {
        
        let postRef = db.collection(Constants.Firebase.posts).document(postId)
        
        postRef.getDocument { snapshot, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let snapshot = snapshot, var post = try? snapshot.data(as: Post.self) else {
                completion(.failure(NSError(domain: "Post not found", code: 404)))
                return
            }
            
            // Zaten beğenmişse kaldır, yoksa ekle
            if post.isLikedBy(userId: userId) {
                post.likes.removeAll { $0 == userId }
            } else {
                post.likes.append(userId)
            }
            
            // Firestore'u güncelle
            postRef.updateData(["likes": post.likes]) { error in
                if let error = error {
                    completion(.failure(error))
                } else {
                    completion(.success(()))
                }
            }
        }
    }
    // MARK: - Authentication

    // Login işlemi
    func signIn(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let userId = authResult?.user.uid else {
                completion(.failure(NSError(domain: "No user ID", code: 0)))
                return
            }
            
            completion(.success(userId))
        }
    }

    // Sign Up işlemi
    func signUp(email: String, password: String, userName: String, completion: @escaping (Result<String, Error>) -> Void) {
        
        Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let userId = authResult?.user.uid else {
                completion(.failure(NSError(domain: "No user ID", code: 0)))
                return
            }
            
            // Kullanıcı oluşturulunca Firestore'a da kaydet
            self.createUser(userId: userId, email: email, userName: userName) { result in
                switch result {
                case .success:
                    completion(.success(userId))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    // Logout
    func signOut(completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            try Auth.auth().signOut()
            completion(.success(()))
        } catch {
            completion(.failure(error))
        }
    }

    // Şu anki kullanıcının ID'sini al
    func getCurrentUserId() -> String? {
        return Auth.auth().currentUser?.uid
    }
}
