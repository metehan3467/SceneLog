import CoreData

final class FavoritesManager {
    
    static let shared = FavoritesManager()
    private init() {}
    
    private let context = CoreDataStack.shared.context
    
    // MARK: - Add
    
    func add(movie: Movie) {
        let entity = MovieEntity(context: context)
        entity.movieID = Int64(movie.id)
        entity.title = movie.title
        
        // Release year parse
        if let date = movie.releaseDate, date.count >= 4 {
            entity.releaseYear = String(date.prefix(4))
        }
        
        entity.posterPath = movie.posterPath
        
        CoreDataStack.shared.saveContext()
    }
    
    // MARK: - Remove
    
    func remove(movieID: Int) {
        if let entity = fetchEntity(movieID: movieID) {
            context.delete(entity)
            CoreDataStack.shared.saveContext()
        }
    }
    
    // MARK: - Check
    
    func isFavorite(movieID: Int) -> Bool {
        return fetchEntity(movieID: movieID) != nil
    }
    
    
    
    func fetchFavorites() -> [MovieEntity] {
           let request = MovieEntity.fetchRequest()
           request.sortDescriptors = [NSSortDescriptor(key: "movieID", ascending: false)]
           request.returnsObjectsAsFaults = false
           return (try? context.fetch(request)) ?? []
       }
    
    
    private func fetchEntity(movieID: Int) -> MovieEntity? {
        let request = MovieEntity.fetchRequest()
        request.predicate = NSPredicate(format: "movieID == %d", movieID)
        request.fetchLimit = 1
        return try? context.fetch(request).first
    }
}
