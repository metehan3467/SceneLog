//
//  SearchVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit

class SearchVC: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    
    

    @IBOutlet weak var searchText: UITextField!
    
    @IBOutlet weak var popularCollection: UICollectionView!
    
    @IBOutlet weak var popularTitle: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        popularCollection.delegate = self
        popularCollection.dataSource = self
       setupUI()
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionCell", for: indexPath) as! SearchCell
        cell.popularImage.image = UIImage(named: "interstaller")
       
        cell.popularImage.layer.cornerRadius = 10
        cell.popularImage.clipsToBounds = true
        cell.popularMovie.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        cell.popularMovie.text = "Interstaller"
        
        return cell
    }
    
    func setupUI(){
        popularTitle.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        searchText.layer.cornerRadius = 14
        searchText.backgroundColor = .darkGray
        searchText.clipsToBounds = true
    
        
    }
}
