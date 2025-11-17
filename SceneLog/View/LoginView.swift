//
//  LoginView.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit
import Firebase
import FirebaseAuth

class LoginView: UIViewController {

    @IBOutlet weak var googleButton: UIButton!
    @IBOutlet weak var mainLabel: UILabel!
    @IBOutlet weak var actionButton: UIButton!
    @IBOutlet weak var emailText: UITextField!
    @IBOutlet weak var confirmpasswordText: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    @IBOutlet weak var formStackView: UIStackView!
    @IBOutlet weak var loginSegment: UISegmentedControl!
    
    // ViewModel instance'ı oluştur
    private let viewModel = AuthViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        loginSegment.selectedSegmentIndex = 0
        segmentChanged(loginSegment)
        updateUI(for: 0)
        view.backgroundColor = .black
        
        let allTextFields = [emailText, passwordText, confirmpasswordText]
        for tf in allTextFields {
            tf?.layer.cornerRadius = 14
            tf?.clipsToBounds = true
            tf?.backgroundColor = .white
            tf?.textColor = .black
        }
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
         view.addGestureRecognizer(tapGesture)
        
        mainLabel.font = UIFont.systemFont(ofSize: 65, weight: .bold)
    }
    
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    func updateUI(for index: Int) {
        if index == 0 {
            confirmpasswordText.isHidden = true
            actionButton.setTitle("Login", for: .normal)
            
            actionButton.removeTarget(nil, action: nil, for: .allEvents)
            actionButton.addTarget(self, action: #selector(loginAction), for: .touchUpInside)
            
        } else {
            confirmpasswordText.isHidden = false
            actionButton.setTitle("Sign Up", for: .normal)
            
            actionButton.removeTarget(nil, action: nil, for: .allEvents)
            actionButton.addTarget(self, action: #selector(signUpAction), for: .touchUpInside)
        }
    }
    
    @objc func loginAction() {
        
        let email = emailText.text ?? ""
        let password = passwordText.text ?? ""
        
      
        actionButton.isEnabled = false
        actionButton.setTitle("Giriş yapılıyor...", for: .normal)
        
        
        viewModel.signIn(email: email, password: password) { [weak self] result in
            
            
            DispatchQueue.main.async {
                self?.actionButton.isEnabled = true
                self?.actionButton.setTitle("Login", for: .normal)
                
                switch result {
                case .success(let userId):
                    
                    print("Giriş başarılı! User ID: \(userId)")
                    self?.performSegue(withIdentifier: "toFeedVC", sender: nil)
                    
                case .failure(let error):
               
                    self?.makeAlert(titleInput: "Error", messageInput: error.localizedDescription)
                }
            }
        }
    }
    
    @objc func signUpAction() {
        
        let email = emailText.text ?? ""
        let password = passwordText.text ?? ""
        let confirmPassword = confirmpasswordText.text ?? ""
        
        
        if password != confirmPassword {
            makeAlert(titleInput: "Error", messageInput: "Şifreler eşleşmiyor")
            return
        }
        
       
        let userName = email.components(separatedBy: "@").first ?? "User"
        
        // Loading state
        actionButton.isEnabled = false
        actionButton.setTitle("Kayıt yapılıyor...", for: .normal)
        
        // ViewModel'e sor
        viewModel.signUp(email: email, password: password, userName: userName) { [weak self] result in
            
            // Ana thread'de UI güncelle
            DispatchQueue.main.async {
                self?.actionButton.isEnabled = true
                self?.actionButton.setTitle("Sign Up", for: .normal)
                
                switch result {
                case .success(let userId):
                    // Başarılı kayıt
                    print("Kayıt başarılı! User ID: \(userId)")
                    self?.performSegue(withIdentifier: "toFeedVC", sender: nil)
                    
                case .failure(let error):
                    // Hata göster
                    self?.makeAlert(titleInput: "Error", messageInput: error.localizedDescription)
                }
            }
        }
    }
    
    @IBAction func googleClicked(_ sender: Any) {
        GoogleAuthManager.shared.signIn(with: self) { [weak self] result in
             switch result {
             case .success:
                 print("Google Login Success")
                 self?.performSegue(withIdentifier: "toFeedVC", sender: nil)

             case .failure(let error):
                 self?.makeAlert(titleInput: "Google Login Error",
                                 messageInput: error.localizedDescription)
             }
         }
        
    }
    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        updateUI(for: sender.selectedSegmentIndex)
    }
    
    func makeAlert(titleInput: String, messageInput: String) {
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion: nil)
    }
}
