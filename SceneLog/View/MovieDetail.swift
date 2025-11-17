//
//  MovieDetail.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 9.11.2025.
//

import UIKit

class MovieDetail: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
   
    


    @IBOutlet weak var detailPoster: UIImageView!
    @IBOutlet weak var detailMovieName: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var releaseYearLabel: UILabel!
    
    @IBOutlet weak var movieTypeLabel: UILabel!
    @IBOutlet weak var rateLabel: UILabel!
    @IBOutlet weak var storylineTitle: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var castingTitle: UILabel!
    
    
    @IBOutlet weak var castingCollection: UICollectionView!
    
    
  
    var movie: Movie?
    
   
    private let viewModel = MovieDetailViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupCollectionView()
    
        if let movie = movie {
            displayMovie(movie)
            fetchCast(for: movie.id)
        }
        
     
    }
    func setupCollectionView() {
        castingCollection.delegate = self
        castingCollection.dataSource = self
        castingCollection.backgroundColor = .clear
        
        // Flow layout ayarları
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 100, height: 140)
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        castingCollection.collectionViewLayout = layout
    }
    func fetchCast(for movieId: Int) {
        viewModel.fetchMovieCast(movieId: movieId) { [weak self] result in
            switch result {
            case .success:
                DispatchQueue.main.async {
                    self?.castingCollection.reloadData()
                }
            case .failure(let error):
                print("Cast yüklenemedi: \(error)")
            }
        }
    }
    func setupUI() {
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
        detailPoster.layer.cornerRadius = 10
        detailPoster.clipsToBounds = true
        detailPoster.contentMode = .scaleAspectFill
        
        detailMovieName.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        detailMovieName.textColor = .white
        
        storylineTitle.text = "Storyline"
        storylineTitle.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        
        castingTitle.text = "Cast"
        castingTitle.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .lightGray
    }
    
    func displayMovie(_ movie: Movie) {
        detailMovieName.text = movie.title
        releaseYearLabel.text = movie.releaseYear ?? "N/A"
        rateLabel.text = "⭐️ \(String(format: "%.1f", movie.voteAverage))/10"
        descriptionLabel.text = movie.overview
        
    
        durationLabel.text = "120 min" // TODO: TMDB'den runtime çek
        
        // Backdrop resmi yükle
        if let backdropURL = movie.backdropURL {
            loadImage(from: backdropURL, into: detailPoster)
        } else if let posterURL = movie.posterURL {
            loadImage(from: posterURL, into: detailPoster)
        }
    }
    
    // Resim yükleme
    private func loadImage(from url: URL, into imageView: UIImageView) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    imageView.image = image
                }
            }
        }.resume()
    }
    
    @IBAction func playTrailerClicked(_ sender: Any) {
        // TODO: YouTube trailer aç
        print("Play Trailer")
    }
    
    @IBAction func addToListClicked(_ sender: Any) {
        guard let movie = movie else { return }
        
        // FAVORİDE Mİ? ÖNCE BAK
        if FavoritesManager.shared.isFavorite(movieID: movie.id) {
            // ZATEN favoride → çıkar
            FavoritesManager.shared.remove(movieID: movie.id)
        } else {
            // DEĞİL → ekle
            FavoritesManager.shared.add(movie: movie)
        }
        
        // YENİ DURUMU KONTROL ET
        let isFavorite = FavoritesManager.shared.isFavorite(movieID: movie.id)
        
        if isFavorite {
            showAlert(title: "Added!", message: "\(movie.title) added to favorites")
        } else {
            showAlert(title: "Removed!", message: "\(movie.title) removed from favorites")
        }
    }
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
          return min(viewModel.cast.count, 10) // İlk 10 oyuncu
      }
      
      func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
          guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MovieDetailCell", for: indexPath) as? MovieDetailCell else {
              return UICollectionViewCell()
          }
          
          let castMember = viewModel.cast[indexPath.item]
          
          // Oyuncu adını ayarla
          cell.castLabel.text = castMember.name ?? "Unknown"
          cell.castLabel.textAlignment = .center
          cell.castLabel.font = UIFont.systemFont(ofSize: 12)
          cell.castLabel.textColor = .white
          
          // Profil resmini yükle
          if let profilePath = castMember.profilePath {
              let imageURL = URL(string: "https://image.tmdb.org/t/p/w185\(profilePath)")
              loadCastImage(from: imageURL, into: cell.castImage)
          } else {
              cell.castImage.image = UIImage(systemName: "person.circle.fill")
              cell.castImage.tintColor = .gray
          }
          
          cell.castImage.layer.cornerRadius = 8
          cell.castImage.clipsToBounds = true
          cell.castImage.contentMode = .scaleAspectFill
          
          return cell
      }
      
      private func loadCastImage(from url: URL?, into imageView: UIImageView) {
          guard let url = url else { return }
          
          URLSession.shared.dataTask(with: url) { data, response, error in
              if let data = data, let image = UIImage(data: data) {
                  DispatchQueue.main.async {
                      imageView.image = image
                  }
              }
          }.resume()
      }
}
