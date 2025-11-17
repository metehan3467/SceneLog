//
//  favoritesCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 14.11.2025.
//

import UIKit

class favoritesCell: UITableViewCell {
    
    @IBOutlet weak var favoriteNameLabel: UILabel!
    @IBOutlet weak var favoriteYear: UILabel!
    @IBOutlet weak var favoriteImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // gorsel ayarlar
        favoriteImage.layer.cornerRadius = 8
        favoriteImage.clipsToBounds = true
        favoriteImage.contentMode = .scaleAspectFill
        
        favoriteNameLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        favoriteNameLabel.textColor = .white
        
        favoriteYear.font = UIFont.systemFont(ofSize: 14)
        favoriteYear.textColor = .lightGray
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    // movie datasini cell e yukle
    func configure(with movie: Movie) {
        favoriteNameLabel.text = movie.title
        favoriteYear.text = movie.releaseYear ?? "N/A"
        
        // poster yukle
        if let posterURL = movie.posterURL {
            loadImage(from: posterURL)
        } else {
            favoriteImage.image = UIImage(systemName: "film")
        }
    }
    
    // resim yukleme fonksiyonu
    private func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.favoriteImage.image = image
                }
            }
        }.resume()
    }
}
