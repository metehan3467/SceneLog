//
//  PostVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 9.11.2025.
//

import UIKit
import FirebaseAuth

class PostVC: UIViewController {
    
    @IBOutlet weak var searchPostMovie: UITextField!
    @IBOutlet weak var postImage: UIImageView!
    @IBOutlet weak var postMovieLabel: UILabel!
    @IBOutlet weak var rateBar: UISlider!
    @IBOutlet weak var postComment: UITextView!
    
    @IBOutlet weak var ratingLabel: UILabel!
    // TableView için film arama sonuçları
    private var searchTableView: UITableView!
    private let viewModel = PostViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupSearchTableView()
        setupTextField()
        setupCommentTextView()
        checkAndCreateUserIfNeeded()
        
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false

         view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    private func checkAndCreateUserIfNeeded() {
        guard let userId = FirebaseService.shared.getCurrentUserId() else {
            print("⚠️ User is not logged in")
            return
        }
        
        guard let email = Auth.auth().currentUser?.email else {
            print("⚠️ Email not found")
            return
        }
        
        // Check if user exists
        FirebaseService.shared.fetchUser(userId: userId) { result in
            switch result {
            case .success(let user):
                print("✅ User already exists: \(user.userName)")
                
            case .failure:
                // User not found → create it
                print("⚠️ User not found, creating a new profile...")
                
                let googleName = Auth.auth().currentUser?.displayName ?? "User"
                
                FirebaseService.shared.createUser(
                    userId: userId,
                    email: email,
                    userName: googleName
                ) { createResult in
                    switch createResult {
                    case .success:
                        print("✅ User successfully created!")
                        DispatchQueue.main.async {
                            self.showAlert(message: "Profile created! You can now share posts.")
                        }
                    case .failure(let error):
                        print("❌ Failed to create user: \(error)")
                    }
                }
            }
        }
    }

    
    func setupUI() {
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
     
        postImage.layer.cornerRadius = 10
        postImage.clipsToBounds = true
        postImage.contentMode = .scaleAspectFit
        postImage.backgroundColor = .clear
        
      
        postMovieLabel.text = "Choose a movie"
        postMovieLabel.textColor = .white
        postMovieLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        

        rateBar.minimumValue = 0
        rateBar.maximumValue = 10
        rateBar.value = 5
        rateBar.tintColor = .systemBlue
        
        ratingLabel.text = "⭐️⭐️ 5.0"
        ratingLabel.textColor = .white
        ratingLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        ratingLabel.textAlignment = .center
        ratingLabel.numberOfLines = 1
        ratingLabel.lineBreakMode = .byWordWrapping
    }
    
    func setupTextField() {
        searchPostMovie.delegate = self
        searchPostMovie.addTarget(self, action: #selector(searchTextChanged), for: .editingChanged)
        searchPostMovie.placeholder = "Film ara..."
        searchPostMovie.backgroundColor = UIColor(white: 0, alpha: 1)
        searchPostMovie.textColor = .white
        searchPostMovie.layer.cornerRadius = 8
        
        // Padding ekle
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: searchPostMovie.frame.height))
        searchPostMovie.leftView = paddingView
        searchPostMovie.leftViewMode = .always
    }
    
    func setupCommentTextView() {
        postComment.delegate = self
        postComment.text = "Write your comment..."
        postComment.textColor = .lightGray
        postComment.backgroundColor = UIColor(white: 0.15, alpha: 1)
        postComment.layer.cornerRadius = 8
        postComment.font = UIFont.systemFont(ofSize: 16)
    }
    
    func setupSearchTableView() {
        searchTableView = UITableView(frame: .zero, style: .plain)
        searchTableView.delegate = self
        searchTableView.dataSource = self
        searchTableView.backgroundColor = UIColor(white: 0.12, alpha: 1)
        searchTableView.separatorColor = .darkGray
        searchTableView.register(UITableViewCell.self, forCellReuseIdentifier: "SearchCell")
        searchTableView.isHidden = true
        searchTableView.layer.cornerRadius = 8
        
        view.addSubview(searchTableView)
        
        // Constraint'ler
        searchTableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            searchTableView.topAnchor.constraint(equalTo: searchPostMovie.bottomAnchor, constant: 4),
            searchTableView.leadingAnchor.constraint(equalTo: searchPostMovie.leadingAnchor),
            searchTableView.trailingAnchor.constraint(equalTo: searchPostMovie.trailingAnchor),
            searchTableView.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    @objc func searchTextChanged() {
        let query = searchPostMovie.text ?? ""
        
        viewModel.searchMovies(query: query) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    self?.searchTableView.isHidden = self?.viewModel.searchResults.isEmpty ?? true
                    self?.searchTableView.reloadData()
                case .failure(let error):
                    print("Search error: \(error)")
                }
            }
        }
    }
    
    func selectMovie(_ movie: Movie) {
        viewModel.selectedMovie = movie
        postMovieLabel.text = movie.title
        searchPostMovie.text = movie.title
        searchTableView.isHidden = true
        
      
        if let posterURL = movie.posterURL {
            loadImage(from: posterURL)
        }
        
        view.endEditing(true)
    }
    
    private func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.postImage.image = image
                }
            }
        }.resume()
    }
    
    @IBAction func postClicked(_ sender: Any) {
        
        // Validasyon
        guard viewModel.selectedMovie != nil else {
            showAlert(message: "Please choose a movie")
            return
        }
        
        guard let commentText = postComment.text,
              commentText != "Write your comment...",
              !commentText.trimmingCharacters(in: .whitespaces).isEmpty else {
            showAlert(message: "Please write a comment.")
            return
        }
        
        let rating = Double(rateBar.value)
        
        // Show posting...
        let alert = UIAlertController(title: nil, message: "Posting...", preferredStyle: .alert)
        let loadingIndicator = UIActivityIndicatorView(frame: CGRect(x: 10, y: 5, width: 50, height: 50))
        loadingIndicator.hidesWhenStopped = true
        loadingIndicator.style = .medium
        loadingIndicator.startAnimating()
        alert.view.addSubview(loadingIndicator)
        present(alert, animated: true)
        
        // Post oluştur
        viewModel.createPost(rating: rating, comment: commentText) { [weak self] result in
            DispatchQueue.main.async {
                alert.dismiss(animated: true) {
                    switch result {
                    case .success(let postId):
                        print("Post successfully created: \(postId)")
                        self?.showAlert(message: "Post shared successfully!") {
                            self?.resetForm()
                            // Return to Feed (if using TabBar)
                            self?.tabBarController?.selectedIndex = 0
                            self?.dismiss(animated: true)
                        }

                    case .failure(let error):
                        self?.showAlert(message: "Post could not be shared: \(error.localizedDescription)")
                    }

                }
            }
        }
    }
    
    @IBAction func sliderChanged(_ sender: UISlider) {
     
           let steppedValue = round(sender.value * 2) / 2
           sender.value = steppedValue

           
       
        let fullStars = Int(steppedValue/2)
        
        
        var starText = String(repeating: "⭐️", count: fullStars)
        
       
        
        // Label update
        ratingLabel.text = "\(starText)  \(steppedValue)"

        
           let generator = UIImpactFeedbackGenerator(style: .light)
           generator.impactOccurred()
    }
    func resetForm() {
        viewModel.selectedMovie = nil
        searchPostMovie.text = ""
        postMovieLabel.text = "Choose a movie"
        postImage.image = nil
        rateBar.value = 5
        postComment.text = "Write your comment..."
        postComment.textColor = .lightGray
    }
    
    func showAlert(message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
}

// MARK: - UITableView Delegate & DataSource
extension PostVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.searchResults.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SearchCell", for: indexPath)
        let movie = viewModel.searchResults[indexPath.row]
        
        cell.textLabel?.text = "\(movie.title) (\(movie.releaseYear ?? "N/A"))"
        cell.textLabel?.textColor = .white
        cell.backgroundColor = UIColor(white: 0.12, alpha: 1)
        cell.selectionStyle = .gray
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = viewModel.searchResults[indexPath.row]
        selectMovie(movie)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - UITextFieldDelegate
extension PostVC: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

// MARK: - UITextViewDelegate
extension PostVC: UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "Write your comment..." {
            textView.text = ""
            textView.textColor = .white
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Write your comment..."
            textView.textColor = .lightGray
        }
    }
}
