import Foundation
import GoogleSignIn
import FirebaseAuth
import Firebase
import UIKit

final class GoogleAuthManager {
    
    static let shared = GoogleAuthManager()
    
    private init() {}
    
    func signIn(with presentingVC: UIViewController,
                completion: @escaping (Result<AuthDataResult, Error>) -> Void) {
        
        guard let clientID = FirebaseApp.app()?.options.clientID else {
            print("❌ Client ID could not be found")
            return
        }
        
        // Google configuration
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        // Open Google login screen
        GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC) { result, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            // Retrieve token information
            guard let idToken = result?.user.idToken?.tokenString else {
                return
            }
            
            let accessToken = result?.user.accessToken.tokenString ?? ""
            
            // Create Firebase credential
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            
            // Sign in to Firebase
            Auth.auth().signIn(with: credential) { authResult, error in
                if let error = error {
                    completion(.failure(error))
                } else if let authResult = authResult {
                    completion(.success(authResult))
                }
            }
        }
    }
}

