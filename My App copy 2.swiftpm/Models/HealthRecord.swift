import Foundation
import CoreData

public class HealthRecord: NSManagedObject {}

extension HealthRecord: Identifiable {
    @NSManaged public var id: UUID
    @NSManaged public var date: Date
    @NSManaged public var symptomText: String
    @NSManaged public var predictedCondition: String
    @NSManaged public var advice: String?
}
