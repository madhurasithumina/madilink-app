import CoreData

struct PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        // Build the model programmatically (Playgrounds-safe)
        let model = NSManagedObjectModel()
        
        // Define entity
        let entity = NSEntityDescription()
        entity.name = "HealthRecord"
        entity.managedObjectClassName = NSStringFromClass(HealthRecord.self)
        
        // Attributes
        var properties: [NSAttributeDescription] = []
        
        let id = NSAttributeDescription()
        id.name = "id"
        id.attributeType = .UUIDAttributeType
        id.isOptional = false
        properties.append(id)
        
        let date = NSAttributeDescription()
        date.name = "date"
        date.attributeType = .dateAttributeType
        date.isOptional = false
        properties.append(date)
        
        let symptom = NSAttributeDescription()
        symptom.name = "symptomText"
        symptom.attributeType = .stringAttributeType
        symptom.isOptional = false
        properties.append(symptom)
        
        let condition = NSAttributeDescription()
        condition.name = "predictedCondition"
        condition.attributeType = .stringAttributeType
        condition.isOptional = false
        properties.append(condition)
        
        let advice = NSAttributeDescription()
        advice.name = "advice"
        advice.attributeType = .stringAttributeType
        advice.isOptional = true
        properties.append(advice)
        
        entity.properties = properties
        model.entities = [entity]
        
        // Create container with that model
        container = NSPersistentContainer(name: "HealthHistory", managedObjectModel: model)
        
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data failed to load store: \(error.localizedDescription)")
            }
        }
        
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
