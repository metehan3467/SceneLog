//
//  SearchCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit
import SDWebImage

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
               movieImage.sd_setImage(
                   with: posterURL,
                   placeholderImage: UIImage(named: "placeholder"),
                   options: [.progressiveLoad, .retryFailed]
               )
           } else {
               movieImage.image = UIImage(named: "placeholder")
           }
       }
    
    override func prepareForReuse() {
           super.prepareForReuse()
           movieImage.sd_cancelCurrentImageLoad()
           movieImage.image = nil
           movieTitle.text = nil
       }
    
}
