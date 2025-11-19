//
//  MovieDetail.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 9.11.2025.
//

import UIKit
import SDWebImage
class MovieDetail: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
   
    

    
    @IBOutlet weak var detailPoster: UIImageView!
    @IBOutlet weak var detailMovieName: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var releaseYearLabel: UILabel!
    
    @IBOutlet weak var movieTypeLabel: UILabel!
    @IBOutlet weak var rateLabel: UILabel!
   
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
        // Background
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
        // Poster Image
        detailPoster.layer.cornerRadius = 12
        detailPoster.clipsToBounds = true
        detailPoster.contentMode = .scaleAspectFill
        detailPoster.layer.shadowColor = UIColor.black.cgColor
        detailPoster.layer.shadowOpacity = 0.5
        detailPoster.layer.shadowOffset = CGSize(width: 0, height: 4)
        detailPoster.layer.shadowRadius = 8
        
        // Movie Name
        detailMovieName.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        detailMovieName.textColor = .white
        detailMovieName.numberOfLines = 2
        
        // Duration Label
        durationLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        durationLabel.textColor = UIColor(white: 0.7, alpha: 1)
        
        // Release Year
        releaseYearLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        releaseYearLabel.textColor = UIColor(white: 0.7, alpha: 1)
        
        // Movie Type
        movieTypeLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        movieTypeLabel.textColor = UIColor(white: 0.7, alpha: 1)
        
        // Rate Label
        rateLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        rateLabel.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1) // Altın sarısı
        
    
        // Description
        descriptionLabel.numberOfLines = 0
        descriptionLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        descriptionLabel.textColor = UIColor(white: 0.75, alpha: 1)
        descriptionLabel.lineBreakMode = .byWordWrapping
        
        // Casting Title
        castingTitle.text = "Cast"
        castingTitle.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        castingTitle.textColor = .white
    }
    func displayMovie(_ movie: Movie) {
        detailMovieName.text = movie.title
        releaseYearLabel.text = movie.releaseYear ?? "N/A"
        rateLabel.text = "⭐️ \(String(format: "%.1f", movie.voteAverage))/10"
        descriptionLabel.text = movie.overview
        
    
        durationLabel.text = "120 min" // TODO: TMDB'den runtime çek
        
        if let genres = movie.genres {
               movieTypeLabel.text = genres.prefix(2).map { $0.name }.joined(separator: ", ")
           } else {
               movieTypeLabel.text = "N/A"
           }
        
        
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
        
        
        if FavoritesManager.shared.isFavorite(movieID: movie.id) {
            
            FavoritesManager.shared.remove(movieID: movie.id)
        } else {
           
            FavoritesManager.shared.add(movie: movie)
        }
        
       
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
        cell.castLabel.text = castMember.name
        cell.castLabel.textAlignment = .center
        cell.castLabel.font = UIFont.systemFont(ofSize: 13, weight: .medium)
        cell.castLabel.textColor = .white
        cell.castLabel.numberOfLines = 2
        
        if let profilePath = castMember.profilePath,
              let imageURL = URL(string: "https://image.tmdb.org/t/p/w185\(profilePath)") {
               cell.castImage.sd_setImage(
                   with: imageURL,
                   placeholderImage: UIImage(systemName: "person.circle.fill"),
                   options: [.progressiveLoad]
               )
           } else {
               cell.castImage.image = UIImage(systemName: "person.circle.fill")
               cell.castImage.tintColor = .darkGray
           }
        
        // Image styling
        cell.castImage.layer.cornerRadius = 10
        cell.castImage.clipsToBounds = true
        cell.castImage.contentMode = .scaleAspectFill
        cell.castImage.layer.borderWidth = 1
        cell.castImage.layer.borderColor = UIColor(white: 0.2, alpha: 1).cgColor
        
        return cell
    }
      
      
}
