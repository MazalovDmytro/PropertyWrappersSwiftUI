//
//  CoreDataStack.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import Foundation
import CoreData

@objc(Song)
public class Song: NSManagedObject {
    @NSManaged public var addedAt: Date
    @NSManaged public var title: String
}

extension Song {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<Song> {
        return NSFetchRequest<Song>(entityName: "Song")
    }
}

final class CoreDataStack {
    static let shared = CoreDataStack()
    
    let container: NSPersistentContainer
    
    private init() {
        let model = NSManagedObjectModel()
        
        let songEntity = NSEntityDescription()
        songEntity.name = "Song"
        songEntity.managedObjectClassName = NSStringFromClass(Song.self)
        
        let title = NSAttributeDescription()
        title.name = "title"
        title.attributeType = .stringAttributeType
        title.isOptional = false
        
        let addedAt = NSAttributeDescription()
        addedAt.name = "addedAt"
        addedAt.attributeType = .dateAttributeType
        addedAt.isOptional = false
        
        songEntity.properties = [title, addedAt]
        model.entities = [songEntity]
        
        container = NSPersistentContainer(name: "Model", managedObjectModel: model)
        
        let desc = NSPersistentStoreDescription()
        desc.type = NSSQLiteStoreType
        desc.url = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent("demo.sqlite")
        container.persistentStoreDescriptions = [desc]
        
        container.loadPersistentStores { _, error in
            if let error = error { fatalError("Core Data failed: \(error)") }
        }
        
        // preload a few rows if empty
        let ctx = container.viewContext
        let fr: NSFetchRequest<Song> = Song.fetchRequest()
        if let count = try? ctx.count(for: fr), count == 0 {
            for i in 1...5 {
                let s = Song(context: ctx)
                s.title = "Song #\(i)"
                s.addedAt = Date().addingTimeInterval(Double(-i) * 3600)
            }
            try? ctx.save()
        }
    }
}
