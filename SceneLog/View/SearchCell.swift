//
//  SearchCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit

class SearchCell: UICollectionViewCell {
    
    @IBOutlet weak var movieImage: UIImageView!
    @IBOutlet weak var movieTitle: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // ImageView UI
        movieImage.layer.cornerRadius = 10
        movieImage.clipsToBounds = true
        movieImage.contentMode = .scaleAspectFill
        
        // Label UI
        movieTitle.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        movieTitle.textColor = .white
        movieTitle.numberOfLines = 2
    }
    
    // MARK: - Configure Cell
    func configure(with movie: Movie) {
        movieTitle.text = movie.title
        
        if let posterURL = movie.posterURL {
            loadImage(from: posterURL)
        } else {
            movieImage.image = UIImage(named: "placeholder")
        }
    }
    
    // MARK: - Load Image
    private func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.movieImage.image = image
                }
            }
        }.resume()
    }
    
    // MARK: - Prepare for reuse
    override func prepareForReuse() {
        super.prepareForReuse()
        movieImage.image = nil
        movieTitle.text = nil
    }
}
