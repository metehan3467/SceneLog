//
//  ProfileViewModel.swift
//  SceneLog
//

import Foundation
import FirebaseAuth

class ProfileViewModel {

    private let firebaseService = FirebaseService.shared

    private(set) var user: User?
    var onUserLoaded: (() -> Void)?

    // Ekranda göstereceğimiz isim
    var displayName: String {
        if let authName = Auth.auth().currentUser?.displayName,
           !authName.isEmpty {
            // Google'dan gelen isim
            return authName
        }
        // Email/password ile kayıtlı kullanıcılar için
        return user?.userName ?? "User"
    }

    // Ekranda göstereceğimiz mail
    var email: String {
        return Auth.auth().currentUser?.email ?? user?.email ?? ""
    }

    func loadUser() {
        guard let currentUserId = firebaseService.getCurrentUserId() else {
            print("❌ Kullanıcı ID yok")
            onUserLoaded?()   // yine de VC'yi tetikle
            return
        }

        firebaseService.fetchUser(userId: currentUserId) { [weak self] result in
            switch result {
            case .success(let fetchedUser):
                self?.user = fetchedUser
                self?.onUserLoaded?()

            case .failure(let error):
                print("❌ Kullanıcı verisi alınamadı:", error.localizedDescription)
                // Firestore'da user yoksa bile en azından Auth'tan gelen veriyi gösterelim
                self?.onUserLoaded?()
            }
        }
    }
}
