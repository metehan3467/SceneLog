//
//  FeedCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit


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
        containerView.backgroundColor = UIColor(white: 0.15, alpha: 1)
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 10
        
        subcontainerView.backgroundColor = UIColor(white: 0.15, alpha: 1)
        subcontainerView.clipsToBounds = true
        subcontainerView.layer.cornerRadius = 10
        
        movieLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        movieLabel.textColor = .gray
        
        cellimageView.layer.cornerRadius = 10
        cellimageView.clipsToBounds = true
        cellimageView.contentMode = .scaleAspectFill
    }
    
    func configure(with post: Post) {
        usernameLabel.text = post.userName
        movieLabel.text = post.movieTitle
        commentLabel.text = post.comment
        ratingLabel.text = "⭐️ \(String(format: "%.1f", post.rating))/10"
        
       
        if let posterPath = post.moviePoster,
           let url = URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)") {
            
            loadImage(from: url)
        } else {
            cellimageView.image = UIImage(named: "placeholder") // Placeholder resmi
        }
    }
    
    // Basit resim yükleme (SDWebImage yoksa)
    private func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.cellimageView.image = image
                }
            }
        }.resume()
    }
}
