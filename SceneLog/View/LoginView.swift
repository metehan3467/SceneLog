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
    
    private let viewModel = AuthViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        loginSegment.selectedSegmentIndex = 0
        segmentChanged(loginSegment)
        updateUI(for: 0)
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }
    
    private func setupUI() {
        // Background
        view.backgroundColor = UIColor(red: 0.05, green: 0.05, blue: 0.05, alpha: 1.0)
        
        // Main Label
        mainLabel.font = UIFont.systemFont(ofSize: 65, weight: .bold)
        mainLabel.textColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
        
        // Segment Control
        setupSegmentControl()
        
        // Text Fields
        setupTextField(emailText, placeholder: "Email")
        setupTextField(passwordText, placeholder: "Password", isSecure: true)
        setupTextField(confirmpasswordText, placeholder: "Confirm Password", isSecure: true)
        
        // Action Button
        setupActionButton()
        
        // Google Button
        setupGoogleButton()
    }
    
    private func setupSegmentControl() {
        loginSegment.backgroundColor = UIColor(white: 0.15, alpha: 1.0)
        loginSegment.selectedSegmentTintColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
        
        // Text attributes
        let normalAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 16, weight: .medium)
        ]
        let selectedAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 16, weight: .semibold)
        ]
        
        loginSegment.setTitleTextAttributes(normalAttributes, for: .normal)
        loginSegment.setTitleTextAttributes(selectedAttributes, for: .selected)
        loginSegment.layer.cornerRadius = 12
        loginSegment.clipsToBounds = true
    }
    
    private func setupTextField(_ textField: UITextField?, placeholder: String, isSecure: Bool = false) {
        guard let tf = textField else { return }
        
        tf.backgroundColor = UIColor(white: 0.15, alpha: 1.0)
        tf.textColor = .white
        tf.tintColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
        tf.layer.cornerRadius = 14
        tf.clipsToBounds = true
        tf.isSecureTextEntry = isSecure
        
        // Border
        tf.layer.borderWidth = 1.5
        tf.layer.borderColor = UIColor(white: 0.25, alpha: 1.0).cgColor
        
        // Padding
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: tf.frame.height))
        tf.leftView = paddingView
        tf.leftViewMode = .always
        tf.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: tf.frame.height))
        tf.rightViewMode = .always
        
        // Placeholder
        tf.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [
                .foregroundColor: UIColor(white: 0.5, alpha: 1.0),
                .font: UIFont.systemFont(ofSize: 16)
            ]
        )
        
        // Font
        tf.font = UIFont.systemFont(ofSize: 16, weight: .regular)
    }
    
    private func setupActionButton() {
        actionButton.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
        actionButton.setTitleColor(.black, for: .normal)
        actionButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        actionButton.layer.cornerRadius = 14
        actionButton.clipsToBounds = true
        
        // Shadow (optional, hafif bir derinlik için)
        actionButton.layer.shadowColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.5).cgColor
        actionButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        actionButton.layer.shadowRadius = 8
        actionButton.layer.shadowOpacity = 0.3
        actionButton.layer.masksToBounds = false
        
        // Pressed state
        actionButton.addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        actionButton.addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside])
    }
    
    private func setupGoogleButton() {
        googleButton.backgroundColor = .white
        googleButton.tintColor = .clear

        googleButton.setTitleColor(.black, for: .normal)
        googleButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        googleButton.layer.cornerRadius = 14
        googleButton.clipsToBounds = true
        
        // Border
        googleButton.layer.borderWidth = 1.0
        googleButton.layer.borderColor = UIColor(white: 0.25, alpha: 1.0).cgColor
        
  
        // Icon eklemek için (Google logosu varsa)
        googleButton.setTitle("  Continue with Google", for: .normal)
        googleButton.contentHorizontalAlignment = .center
        
        // Pressed state
        googleButton.addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        googleButton.addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside])
    }
    
    @objc private func buttonPressed(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            sender.alpha = 0.8
        }
    }
    
    @objc private func buttonReleased(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = .identity
            sender.alpha = 1.0
        }
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func updateUI(for index: Int) {
        UIView.animate(withDuration: 0.3) {
            if index == 0 {
                self.confirmpasswordText.isHidden = true
                self.confirmpasswordText.alpha = 0
                self.formStackView.layoutMargins = UIEdgeInsets(top: 0, left: 0, bottom: 80, right: 0)
                self.formStackView.isLayoutMarginsRelativeArrangement = true
                self.actionButton.setTitle("Login", for: .normal)
                
                self.actionButton.removeTarget(nil, action: nil, for: .allEvents)
                self.actionButton.addTarget(self, action: #selector(self.loginAction), for: .touchUpInside)
                // Re-add animation targets
                self.actionButton.addTarget(self, action: #selector(self.buttonPressed), for: .touchDown)
                self.actionButton.addTarget(self, action: #selector(self.buttonReleased), for: [.touchUpInside, .touchUpOutside])
                
            } else {
                self.confirmpasswordText.isHidden = false
                self.confirmpasswordText.alpha = 1
                self.formStackView.layoutMargins = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
                self.formStackView.isLayoutMarginsRelativeArrangement = true
                
                self.actionButton.setTitle("Sign Up", for: .normal)
                
                self.actionButton.removeTarget(nil, action: nil, for: .allEvents)
                self.actionButton.addTarget(self, action: #selector(self.signUpAction), for: .touchUpInside)
                // Re-add animation targets
                self.actionButton.addTarget(self, action: #selector(self.buttonPressed), for: .touchDown)
                self.actionButton.addTarget(self, action: #selector(self.buttonReleased), for: [.touchUpInside, .touchUpOutside])
            }
        }
    }
    
    @objc func loginAction() {
        let email = emailText.text ?? ""
        let password = passwordText.text ?? ""
        
        guard !email.isEmpty, !password.isEmpty else {
            makeAlert(titleInput: "Error", messageInput: "Please fill in all fields")
            return
        }
        
        actionButton.isEnabled = false
        actionButton.setTitle("Logging in...", for: .normal)
        actionButton.alpha = 0.6
        
        viewModel.signIn(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                self?.actionButton.isEnabled = true
                self?.actionButton.setTitle("Login", for: .normal)
                self?.actionButton.alpha = 1.0
                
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
        
        guard !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            makeAlert(titleInput: "Error", messageInput: "Please fill in all fields")
            return
        }
        
        if password != confirmPassword {
            makeAlert(titleInput: "Error", messageInput: "Passwords do not match")
            return
        }
        
        if password.count < 6 {
            makeAlert(titleInput: "Error", messageInput: "Password must be at least 6 characters")
            return
        }
        
        let userName = email.components(separatedBy: "@").first ?? "User"
        
        actionButton.isEnabled = false
        actionButton.setTitle("Signing up...", for: .normal)
        actionButton.alpha = 0.6
        
        viewModel.signUp(email: email, password: password, userName: userName) { [weak self] result in
            DispatchQueue.main.async {
                self?.actionButton.isEnabled = true
                self?.actionButton.setTitle("Sign Up", for: .normal)
                self?.actionButton.alpha = 1.0
                
                switch result {
                case .success(let userId):
                    print("Kayıt başarılı! User ID: \(userId)")
                    self?.performSegue(withIdentifier: "toFeedVC", sender: nil)
                    
                case .failure(let error):
                    self?.makeAlert(titleInput: "Error", messageInput: error.localizedDescription)
                }
            }
        }
    }
    
    @IBAction func googleClicked(_ sender: Any) {
        googleButton.isEnabled = false
        googleButton.alpha = 0.6
        
        GoogleAuthManager.shared.signIn(with: self) { [weak self] result in
            DispatchQueue.main.async {
                self?.googleButton.isEnabled = true
                self?.googleButton.alpha = 1.0
                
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
