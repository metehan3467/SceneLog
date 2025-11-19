//
//  favoritesCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 14.11.2025.
//

import UIKit
import SDWebImage

class favoritesCell: UITableViewCell {
    
    @IBOutlet weak var favoriteNameLabel: UILabel!
    @IBOutlet weak var favoriteYear: UILabel!
    @IBOutlet weak var favoriteImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // gorsel ayarlar
        favoriteImage.layer.cornerRadius = 8
        favoriteImage.clipsToBounds = true
        favoriteImage.contentMode = .scaleAspectFit
        
        favoriteNameLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        favoriteNameLabel.textColor = .white
        
        favoriteYear.font = UIFont.systemFont(ofSize: 14)
        favoriteYear.textColor = .lightGray
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    

    func configure(with movie: Movie) {
         favoriteNameLabel.text = movie.title
         favoriteYear.text = movie.releaseYear ?? "N/A"
         
         if let posterURL = movie.posterURL {
             favoriteImage.sd_setImage(
                 with: posterURL,
                 placeholderImage: UIImage(systemName: "film"),
                 options: [.progressiveLoad, .retryFailed]
             )
         } else {
             favoriteImage.image = UIImage(systemName: "film")
         }
     }
    
    override func prepareForReuse() {
           super.prepareForReuse()
           favoriteImage.sd_cancelCurrentImageLoad()
           favoriteImage.image = nil
       }
 
}
