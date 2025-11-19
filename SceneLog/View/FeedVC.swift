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
    
   
    
    // Refresh Control
    private let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        feedTable.delegate = self
        feedTable.dataSource = self
        feedTable.separatorStyle = .none
        
        // Daha koyu ve modern arka plan
        view.backgroundColor = UIColor(white: 0.05, alpha: 1)
        feedTable.backgroundColor = UIColor(white: 0.05, alpha: 1)
        
        // TableView'e padding ekle
        feedTable.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0)
        
        setupRefreshControl()
        
        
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
        
        cell.backgroundColor = .clear
        cell.selectionStyle = .none
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 320
    }
    

    
    // Empty State
    private var emptyStateLabel: UILabel?
    
    func showEmptyState() {
        if emptyStateLabel == nil {
            let label = UILabel()
            label.text = "🎬 Henüz post yok\n\nİlk film yorumunu sen paylaş!"
            label.textAlignment = .center
            label.textColor = UIColor(white: 0.5, alpha: 1)
            label.numberOfLines = 0
            label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
            label.translatesAutoresizingMaskIntoConstraints = false
            
            view.addSubview(label)
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
                label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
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
