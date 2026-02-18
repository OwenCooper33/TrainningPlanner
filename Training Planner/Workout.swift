//
//  Workout.swift
//  Training Planner
//
//  Defines the Core Data entity for Workout
//

import Foundation
import CoreData

@objc(Workout)
public class Workout: NSManagedObject {}

extension Workout {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Workout> {
        return NSFetchRequest<Workout>(entityName: "Workout")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var date: Date?
    @NSManaged public var isCompleted: Bool
    @NSManaged public var type: String? // e.g., "cycling", "running", "swimming"
    @NSManaged public var duration: Double // seconds, optional
    @NSManaged public var distance: Double // km/meters, optional
    @NSManaged public var source: String? // "Strava" or "User" etc.
    @NSManaged public var plan: TrainingPlan?
}

