//
//  FeedVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit

class FeedVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var feedTable: UITableView!
    
    // ViewModel instance'ı
    private let viewModel = FeedViewModel()
    
    // Şu anki kullanıcı ID'si
    private var currentUserId: String?
    
    // Refresh Control
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        feedTable.delegate = self
        feedTable.dataSource = self
        feedTable.separatorStyle = .none
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        feedTable.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
        // Refresh Control ekle
        setupRefreshControl()
        
        // Kullanıcı ID'sini al
        currentUserId = FirebaseService.shared.getCurrentUserId()
        
        navigationController?.navigationBar.topItem?.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.add, target: self, action: #selector(addButtonClicked))
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Ekran her göründüğünde postları yenile
        loadPosts()
    }
    
    func setupRefreshControl() {
        refreshControl.tintColor = .white
        refreshControl.addTarget(self, action: #selector(refreshPosts), for: .valueChanged)
        feedTable.refreshControl = refreshControl
    }
    
    @objc func refreshPosts() {
        loadPosts()
    }
    
    // Post'ları yükle
    func loadPosts() {
        viewModel.fetchPosts { [weak self] result in
            DispatchQueue.main.async {
                // Refresh control'u durdur
                self?.refreshControl.endRefreshing()
                
                switch result {
                case .success:
                    // Başarılı, tableView'ı yenile
                    self?.feedTable.reloadData()
                    print("✅ \(self?.viewModel.numberOfPosts() ?? 0) post yüklendi")
                    
                case .failure(let error):
                    // Hata göster
                    print("❌ Post yükleme hatası: \(error.localizedDescription)")
                    self?.showAlert(title: "Error", message: "Post'lar yüklenemedi")
                }
            }
        }
    }
    
    // MARK: - TableView DataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let count = viewModel.numberOfPosts()
        
        // Eğer post yoksa boş mesajı göster
        if count == 0 {
            showEmptyState()
        } else {
            hideEmptyState()
        }
        
        return count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = feedTable.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! FeedCell
        
        // ViewModel'den post al
        if let post = viewModel.post(at: indexPath.row) {
            cell.configure(with: post) // Cell'i configure et
        }
        
        cell.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 290
    }
    
    // Cell'e tıklandığında (Like butonu için)
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        // Like/Unlike işlemi
        if let userId = currentUserId {
            viewModel.toggleLike(at: indexPath.row, userId: userId) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success:
                        // Like/Unlike başarılı, sadece o cell'i güncelle
                        tableView.reloadRows(at: [indexPath], with: .none)
                        
                    case .failure(let error):
                        print("Like hatası: \(error.localizedDescription)")
                    }
                }
            }
        }
    }
    
    // Empty State
    private var emptyStateLabel: UILabel?
    
    func showEmptyState() {
        if emptyStateLabel == nil {
            let label = UILabel()
            label.text = "Henüz post yok\nİlk postu sen paylaş! 🎬"
            label.textAlignment = .center
            label.textColor = .lightGray
            label.numberOfLines = 0
            label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
            label.translatesAutoresizingMaskIntoConstraints = false
            
            view.addSubview(label)
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
            
            emptyStateLabel = label
        }
        emptyStateLabel?.isHidden = false
    }
    
    func hideEmptyState() {
        emptyStateLabel?.isHidden = true
    }
    
    // Alert göster
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion: nil)
    }
    
    @objc func addButtonClicked(){
        performSegue(withIdentifier: "toPostVC", sender: nil)
    }
}
