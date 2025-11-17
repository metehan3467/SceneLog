//
//  SearchVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit

class SearchVC: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UITextFieldDelegate {
    
    @IBOutlet weak var searchText: UITextField!
    @IBOutlet weak var popularCollection: UICollectionView!
    @IBOutlet weak var popularTitle: UILabel!
    @IBOutlet weak var topRatedCollection: UICollectionView!
    
    private let viewModel = SearchViewModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        popularCollection.delegate = self
        popularCollection.dataSource = self
        searchText.delegate = self
        
        
        topRatedCollection.delegate = self
        topRatedCollection.dataSource = self
        setupUI()
        loadPopularMovies()
        loadTopRatedMovies()
    }
    
   
    func loadPopularMovies() {
        viewModel.fetchPopularMovies { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    // Başarılı, collection'ı yenile
                    self?.popularCollection.reloadData()
                    
                case .failure(let error):
                    // Hata göster
                    print("Popular filmler yüklenemedi: \(error.localizedDescription)")
                    self?.showAlert(title: "Error", message: "Filmler yüklenemedi")
                }
            }
        }
    }
    func loadTopRatedMovies() {
        viewModel.fetchTopRatedMovies { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    // Başarılı, collection'ı yenile
                    self?.topRatedCollection.reloadData()
                    
                case .failure(let error):
                    // Hata göster
                    print("Top rated filmler yüklenemedi: \(error.localizedDescription)")
                    self?.showAlert(title: "Error", message: "Filmler yüklenemedi")
                }
            }
        }
    }
    
    // Film ara (TextField değişince)
    func searchMovies(query: String) {
        // Arama yapılıyor mu kontrol et
        if query.isEmpty {
            viewModel.isSearching = false
            popularTitle.text = "Popular Movies"
            popularCollection.reloadData()
            return
        }
        
        popularTitle.text = "Arama Sonuçları"
        
        viewModel.searchMovies(query: query) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    // Arama başarılı
                    self?.popularCollection.reloadData()
                    
                case .failure(let error):
                    // Hata göster
                    print("Arama hatası: \(error.localizedDescription)")
                }
            }
        }
    }
    
    // MARK: - CollectionView DataSource
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == popularCollection {
            return viewModel.numberOfMovies()
        } else {
            return viewModel.topRatedMovies.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SearchCell", for: indexPath) as! SearchCell
        
        if collectionView == popularCollection {
            if let movie = viewModel.movie(at: indexPath.row) {
                cell.configure(with: movie)
            }
        } else {
            let movie = viewModel.topRatedMovies[indexPath.row]
            cell.configure(with: movie)
        }
        
        return cell
    }
    
    // Film'e tıklandığında
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if let movie = viewModel.movie(at: indexPath.row) {
            // MovieDetail ekranına git
            performSegue(withIdentifier: "toMovieDetail", sender: movie)
        }
    }
    
    // MARK: - TextField Delegate
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // Enter'a basınca arama yap
        textField.resignFirstResponder()
        if let query = textField.text {
            searchMovies(query: query)
        }
        return true
    }
    
    // TextField değişince (real-time search)
 
    @IBAction func searchChanged(_ sender: UITextField) {
        if let query = sender.text {
            // Debounce için küçük bir delay ekle (opsiyonel)
            NSObject.cancelPreviousPerformRequests(withTarget: self, selector: #selector(performSearch), object: nil)
            perform(#selector(performSearch), with: nil, afterDelay: 0.5)
        }
    }
    
    @objc func performSearch() {
        if let query = searchText.text {
            searchMovies(query: query)
        }
    }
    
    // MARK: - Navigation
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toMovieDetail",
           let movieDetailVC = segue.destination as? MovieDetail,
           let movie = sender as? Movie {
            // Movie bilgisini MovieDetail'e gönder
            movieDetailVC.movie = movie
        }
    }
    
    // UI Setup
    func setupUI() {
        popularTitle.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        popularTitle.text = "Popular Movies"
        
        searchText.layer.cornerRadius = 14
        searchText.backgroundColor = .darkGray
        searchText.clipsToBounds = true
        searchText.placeholder = "Film ara..."
        
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        popularCollection.backgroundColor = UIColor(white: 0.08, alpha: 1)
        topRatedCollection.backgroundColor = UIColor(white: 0.08, alpha: 1)
    }
    
    // Alert göster
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        self.present(alert, animated: true, completion: nil)
    }
}
