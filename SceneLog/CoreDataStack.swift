import CoreData

final class CoreDataStack {

    static let shared = CoreDataStack()

    private init() {}

    // Persistent Container (Database motoru)
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "SceneLog")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("❌ CoreData yüklenirken hata oluştu: \(error)")
            }
        }
        return container
    }()

    // Ana context (CRUD işlemlerini bununla yapıyoruz)
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }

    // Kaydetme fonksiyonu
    func saveContext() {
        let context = persistentContainer.viewContext

        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("❌ CoreData save error:", error)
            }
        }
    }
}
