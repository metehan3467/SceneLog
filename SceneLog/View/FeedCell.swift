//
//  FeedCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit
import SDWebImage

class FeedCell: UITableViewCell {
   
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var usernameLabel: UILabel!
    @IBOutlet weak var cellimageView: UIImageView!
    @IBOutlet weak var subcontainerView: UIView!
    @IBOutlet weak var movieLabel: UILabel!
    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setupUI() {
        // Ana Container
        containerView.backgroundColor = UIColor(white: 0.12, alpha: 1)
        containerView.clipsToBounds = false
        containerView.layer.cornerRadius = 16
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerView.layer.shadowRadius = 8
        
        // Alt Container (Bilgi Alanı)
        subcontainerView.backgroundColor = UIColor(white: 0.12, alpha: 1)
        subcontainerView.clipsToBounds = true
        subcontainerView.layer.cornerRadius = 12
        
        // Username Label
        usernameLabel.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        usernameLabel.textColor = UIColor(red: 0.6, green: 0.8, blue: 1.0, alpha: 1.0) // Açık mavi
        
        // Movie Title Label
        movieLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        movieLabel.textColor = .white
        
        // Comment Label
        commentLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        commentLabel.textColor = UIColor(white: 0.85, alpha: 1)
        commentLabel.numberOfLines = 2
        
        // Rating Label
        ratingLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        ratingLabel.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0) // Altın sarısı
        
        // Image View
        cellimageView.layer.cornerRadius = 12
        cellimageView.clipsToBounds = true
        cellimageView.contentMode = .scaleAspectFit
        cellimageView.backgroundColor = UIColor(white: 0.2, alpha: 1)
    }
    
    func configure(with post: Post) {
           usernameLabel.text = "👤 \(post.userName)"
           movieLabel.text = post.movieTitle
           commentLabel.text = post.comment
           
           let ratingValue = post.rating
           let stars = String(repeating: "⭐️", count: Int(ratingValue / 2))
           ratingLabel.text = "\(stars) \(String(format: "%.1f", ratingValue))"
           
           if let posterPath = post.movieBackdrop,
              let url = URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)") {
               
               cellimageView.sd_setImage(
                   with: url,
                   placeholderImage: nil,
                   options: [.progressiveLoad, .retryFailed]
               ) { [weak self] _, _, _, _ in
                   self?.cellimageView.backgroundColor = .clear
               }
           } else {
               cellimageView.image = UIImage(systemName: "film.fill")
               cellimageView.tintColor = UIColor(white: 0.4, alpha: 1)
               cellimageView.contentMode = .center
           }
       }
    
    override func prepareForReuse() {
            super.prepareForReuse()
            cellimageView.sd_cancelCurrentImageLoad()
            cellimageView.image = nil
            cellimageView.backgroundColor = UIColor(white: 0.2, alpha: 1)
        }
}
extension FeedCell {
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Animasyonlu görünüm
        containerView.alpha = 0.0
        containerView.transform = CGAffineTransform(translationX: 0, y: 20)
        
        UIView.animate(withDuration: 0.4, delay: 0, options: .curveEaseOut) {
            self.containerView.alpha = 1.0
            self.containerView.transform = .identity
        }
    }
}
