//
//  TrainingPlan.swift
//  Training Planner
//
//  Defines the Core Data entity for TrainingPlan
//

import Foundation
import CoreData

@objc(TrainingPlan)
public class TrainingPlan: NSManagedObject {}

extension TrainingPlan {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<TrainingPlan> {
        return NSFetchRequest<TrainingPlan>(entityName: "TrainingPlan")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var startDate: Date?
    @NSManaged public var endDate: Date?
    @NSManaged public var workouts: NSSet? // Relationship: One plan has many workouts
}

// MARK: Generated accessors for workouts
extension TrainingPlan {
    @objc(addWorkoutsObject:)
    @NSManaged public func addToWorkouts(_ value: Workout)

    @objc(removeWorkoutsObject:)
    @NSManaged public func removeFromWorkouts(_ value: Workout)

    @objc(addWorkouts:)
    @NSManaged public func addToWorkouts(_ values: NSSet)

    @objc(removeWorkouts:)
    @NSManaged public func removeFromWorkouts(_ values: NSSet)
}
