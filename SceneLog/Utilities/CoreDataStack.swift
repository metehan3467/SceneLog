import CoreData

final class CoreDataStack {

    static let shared = CoreDataStack()

    private init() {}

    // Persistent Container (Database engine)
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "SceneLog")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("❌ Error loading CoreData: \(error)")
            }
        }
        return container
    }()

    // Main context (Used for CRUD operations)
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }

    // Save function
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
