//
//  SearchVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit

class SearchVC: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UITextFieldDelegate, UITableViewDelegate, UITableViewDataSource {
    
    
    
    
    @IBOutlet weak var searchText: UITextField!
    @IBOutlet weak var popularCollection: UICollectionView!
    @IBOutlet weak var popularTitle: UILabel!
    @IBOutlet weak var topRatedCollection: UICollectionView!
    
    @IBOutlet weak var topRatedTitle: UILabel!
    private var searchTableView: UITableView!
    
    private var searchWorkItem: DispatchWorkItem?
    
    private let viewModel = SearchViewModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        popularCollection.delegate = self
        popularCollection.dataSource = self
        searchText.delegate = self
        setupSearchTableView()
        
        
        topRatedCollection.delegate = self
        topRatedCollection.dataSource = self
        setupUI()
        setupTextField()
        loadPopularMovies()
        loadTopRatedMovies()
        dismissEvent()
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
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == popularCollection {
            if let movie = viewModel.movie(at: indexPath.row) {
                performSegue(withIdentifier: "toMovieDetail", sender: movie)
            }
        } else {
            let movie = viewModel.topRatedMovies[indexPath.row]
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
    
    
    func setupSearchTableView() {
        searchTableView = UITableView(frame: .zero, style: .plain)
        searchTableView.delegate = self
        searchTableView.dataSource = self
        searchTableView.backgroundColor = UIColor(white: 0.12, alpha: 1)
        searchTableView.separatorColor = .darkGray
        searchTableView.register(UITableViewCell.self, forCellReuseIdentifier: "SearchResultCell")
        searchTableView.isHidden = true
        searchTableView.layer.cornerRadius = 8
        searchTableView.isUserInteractionEnabled = true
        
        view.addSubview(searchTableView)
        view.bringSubviewToFront(searchTableView)  // TableView en üste gelsin
        view.bringSubviewToFront(searchText)
        
        
        
        
        
        searchTableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            searchTableView.topAnchor.constraint(equalTo: searchText.bottomAnchor, constant: 4),
            searchTableView.leadingAnchor.constraint(equalTo: searchText.leadingAnchor),
            searchTableView.trailingAnchor.constraint(equalTo: searchText.trailingAnchor),
            searchTableView.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    
    
    
    @objc func performSearch() {
        if let query = searchText.text {
            searchMovies(query: query)
        }
    }
    func setupTextField() {
        searchText.delegate = self
        searchText.addTarget(self, action: #selector(searchTextChanged), for: .editingChanged)
        searchText.placeholder = "Film ara..."
        searchText.backgroundColor = UIColor(white: 0, alpha: 1)
        searchText.textColor = .white
        searchText.layer.cornerRadius = 8
        
        // Padding ekle
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: searchText.frame.height))
        searchText.leftView = paddingView
        searchText.leftViewMode = .always
    }
    @objc func searchTextChanged() {
        let query = searchText.text ?? ""
        
        if query.isEmpty {
            searchTableView.isHidden = true
            viewModel.isSearching = false
            popularTitle.text = "Popular Movies"
            popularCollection.reloadData() // EKLE
            return
        }
        
        searchWorkItem?.cancel()
        
        let workItem = DispatchWorkItem { [weak self] in
            self?.viewModel.searchMovies(query: query) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success:
                        let isEmpty = self?.viewModel.searchResults.isEmpty ?? true
                        self?.searchTableView.isHidden = isEmpty
                        self?.searchTableView.reloadData()
                        
                        // ÖNEMLİ: Collection'ı da güncelle
                        if !isEmpty {
                            self?.popularTitle.text = "Arama Sonuçları"
                            self?.popularCollection.reloadData()
                            
                        }
                        
                    case .failure(let error):
                        print("Search error: \(error)")
                    }
                }
            }
        }
        
        searchWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: workItem)
    }
    
    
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
        
        topRatedTitle.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        topRatedTitle.text = "Top Rated Movies"
        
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
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.searchResults.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SearchResultCell", for: indexPath)
        let movie = viewModel.searchResults[indexPath.row]
        
        cell.textLabel?.text = "\(movie.title) (\(movie.releaseYear ?? "N/A"))"
        cell.textLabel?.textColor = .white
        cell.backgroundColor = UIColor(white: 0.12, alpha: 1)
        cell.selectionStyle = .gray
        
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard indexPath.row < viewModel.searchResults.count else {
            print("Index out of bounds")
            return
        }
        
        let movie = viewModel.searchResults[indexPath.row]
        tableView.deselectRow(at: indexPath, animated: true)
        
        // Search durumunu sıfırla
        searchText.text = ""
        viewModel.isSearching = false
        searchTableView.isHidden = true
        
        // Popular Movies'e geri dön
        popularTitle.text = "Popular Movies"
        popularCollection.reloadData()
        
        print("✅ Selected movie: \(movie.title)")
        
        // Movie detail'e git
        DispatchQueue.main.async {
            self.performSegue(withIdentifier: "toMovieDetail", sender: movie)
        }
    }
        
        func dismissEvent(){
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
            tapGesture.cancelsTouchesInView = false
            view.addGestureRecognizer(tapGesture)
        }
        @objc func dismissKeyboard() {
            view.endEditing(true)
            searchTableView.isHidden = true
        }
    }

