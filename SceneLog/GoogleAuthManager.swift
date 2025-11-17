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
            print("❌ Client ID bulunamadı")
            return
        }
        
        // Google config
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        // Google login ekranını aç
        GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC) { result, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            // Token bilgilerini al
            guard let idToken = result?.user.idToken?.tokenString else {
                return
            }
            
            let accessToken = result?.user.accessToken.tokenString ?? ""
            
            // Firebase credential oluştur
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            
            // Firebase’e giriş yap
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
