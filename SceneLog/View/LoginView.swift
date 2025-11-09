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

    
    @IBOutlet weak var mainLabel: UILabel!
    @IBOutlet weak var actionButton: UIButton!
    @IBOutlet weak var emailText: UITextField!
    @IBOutlet weak var confirmpasswordText: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    @IBOutlet weak var formStackView: UIStackView!
    @IBOutlet weak var loginSegment: UISegmentedControl!
    
    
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
        mainLabel.font = UIFont.systemFont(ofSize: 65, weight: .bold)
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
    
    @objc func loginAction(){
        if emailText.text != "" && passwordText.text != "" {
            
            Auth.auth().signIn(withEmail: emailText.text!, password: passwordText.text!) { authdata, error in
                
                if error != nil {
                    self.makeAlert(titleInput: "Error", messageInput: error?.localizedDescription ?? "Error")
                }else {
                    self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                }
             }
        }else {
            makeAlert(titleInput: "Error", messageInput: "Email/Password")
        }
    }
        
    
    @objc func signUpAction(){
       
        guard let password = passwordText.text,
              let confirmPassword = confirmpasswordText.text else { return }

        if password != confirmPassword {
            makeAlert(titleInput: "Error", messageInput: "Passwords do not match.")
            return
        }
        
        
        
        if emailText.text != "" && passwordText.text != "" {
            Auth.auth().createUser(withEmail: emailText.text!, password: passwordText.text!) { authdata, error in
               
                DispatchQueue.main.async {
                    if error != nil {
                        self.makeAlert(titleInput: "Error", messageInput: error?.localizedDescription ?? "Error")
                    }else {
                        self.performSegue(withIdentifier: "toFeedVC", sender: nil)
                    }
                }
                
             }
        }else {
            makeAlert(titleInput: "Error", messageInput: "Email/Password")
        }
        
    }
    
    
    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        updateUI(for: sender.selectedSegmentIndex)
    }
    func makeAlert(titleInput:String, messageInput:String){
        
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion: nil)
        
    }


}
