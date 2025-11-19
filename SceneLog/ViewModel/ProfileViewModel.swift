//
//  ProfileViewModel.swift
//  SceneLog
//

import Foundation
import FirebaseAuth

class ProfileViewModel {

    var firebaseService: FirebaseServiceProtocol
    init(firebaseService: FirebaseServiceProtocol = FirebaseService.shared) {
        self.firebaseService = firebaseService
    }

    private(set) var user: User?
    var onUserLoaded: (() -> Void)?

    // Name to display on the screen
    var displayName: String {
        if let authName = Auth.auth().currentUser?.displayName,
           !authName.isEmpty {
            // Name coming from Google
            return authName
        }
        // For email/password registered users
        return user?.userName ?? "User"
    }

    // Email to display on screen
    var email: String {
        return Auth.auth().currentUser?.email ?? user?.email ?? ""
    }

    func loadUser() {
        guard let currentUserId = firebaseService.getCurrentUserId() else {
            print("❌ No user ID")
            onUserLoaded?()
            return
        }

        firebaseService.fetchUser(userId: currentUserId) { [weak self] result in
            switch result {
            case .success(let fetchedUser):
                self?.user = fetchedUser
                self?.onUserLoaded?()

            case .failure(let error):
                print("❌ Failed to fetch user data:", error.localizedDescription)
                // Even if the user is not in Firestore, show at least Auth info
                self?.onUserLoaded?()
            }
        }
    }
}
