//
//  FavoritesVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 12.11.2025.
//

import UIKit

class FavoritesVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
   
    @IBOutlet weak var favoritesTable: UITableView!
    private var favoriteMovies: [Movie] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        favoritesTable.delegate = self
        favoritesTable.dataSource = self
        favoritesTable.backgroundColor = UIColor(white: 0.08, alpha: 1)
        
 
    }
    
    // ekran her goruneceginde tabloyu yenile
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadFavorites()

    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let count = favoriteMovies.count

        
        // eger favori yoksa mesaj goster
        if count == 0 {
            showEmptyMessage()
        } else {
            hideEmptyMessage()
        }
        
        return count
    }
    private func loadFavorites() {
        let entities = FavoritesManager.shared.fetchFavorites()
        favoriteMovies = entities.map { Movie(entity: $0) }
        favoritesTable.reloadData()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "favoritesCell", for: indexPath) as? favoritesCell else {
            return UITableViewCell()
        }
        
        let movie = favoriteMovies[indexPath.row]
        cell.configure(with: movie)
        cell.backgroundColor = .clear
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toMovieDetail",
           let movieDetailVC = segue.destination as? MovieDetail,
           let movie = sender as? Movie {
            // Movie bilgisini MovieDetail'e gönder
            movieDetailVC.movie = movie
        }
    }
    // cell tiklandiginda detay sayfasina git
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let movie = favoriteMovies[indexPath.row]
        
        // MovieDetail sayfasina git
        performSegue(withIdentifier: "toMovieDetail", sender: movie)
    }
    
    // kaydirarak silme ozelligi
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let movie = favoriteMovies[indexPath.row]
            FavoritesManager.shared.remove(movieID: movie.id)
            favoriteMovies.remove(at: indexPath.row)

            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    // bos mesaji goster
    private func showEmptyMessage() {
        let emptyLabel = UILabel(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: view.bounds.height))
        emptyLabel.text = "No favorites yet!\nAdd movies from detail page."
        emptyLabel.textAlignment = .center
        emptyLabel.textColor = .lightGray
        emptyLabel.numberOfLines = 0
        emptyLabel.font = UIFont.systemFont(ofSize: 18)
        emptyLabel.tag = 999
        
        favoritesTable.backgroundView = emptyLabel
    }
    
    // bos mesaji gizle
    private func hideEmptyMessage() {
        favoritesTable.backgroundView = nil
    }
}
