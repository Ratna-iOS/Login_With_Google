//
//  CoredataManager.swift
//  BookXpert
//
//  Created by chetu on 18/04/25.
//

import Foundation
import UIKit
import CoreData
import FirebaseAuth

class CoredataManager {
    
    static let shared = CoredataManager()
    
    private let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

    private init() { }

    // MARK: - Save User
    func saveUser(id: String, name: String, email: String, image: String) {
        let fetchRequest: NSFetchRequest<Entity> = Entity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)

        if let existing = try? context.fetch(fetchRequest), existing.first != nil {
            return
        }

        let user = Entity(context: context)
        user.id = id
        user.name = name
        user.email = email
        user.image = image

        saveContext()
        print("✅ User saved")
    }

    // MARK: - Fetch User
    func fetchUser() -> Entity? {
        let request: NSFetchRequest<Entity> = Entity.fetchRequest()
        return try? context.fetch(request).first
    }

    // MARK: - Delete All Users
    func deleteAllUsers() {
        let request: NSFetchRequest<Entity> = Entity.fetchRequest()
        if let users = try? context.fetch(request) {
            for user in users {
                context.delete(user)
            }
            saveContext()
            print("🗑️ All users deleted")
        }
    }

    // MARK: - Save Product (Create)
    func saveProduct(product: APIModel) {
        let fetchRequest: NSFetchRequest<ProductEntity> = ProductEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", product.id)

        if let existing = try? context.fetch(fetchRequest), existing.first != nil {
            return // Avoid duplicates
        }

        let newProduct = ProductEntity(context: context)
        newProduct.id = product.id
        newProduct.name = product.name
        newProduct.dataColor = product.data?.dataColor
        newProduct.dataCapacity = product.data?.dataCapacity
        newProduct.dataPrice = product.data?.dataPrice ?? 0
        newProduct.descriptionText = product.data?.description
     //   newProduct.capacityGB = product.data?.capacityGB ?? 0
        newProduct.capacity = product.data?.capacity
        newProduct.color = product.data?.color
        newProduct.screenSize = product.data?.screenSize ?? 0
        newProduct.caseSize = product.data?.caseSize
        newProduct.cpuModel = product.data?.cpuModel
        newProduct.dataGeneration = product.data?.dataGeneration
        newProduct.hardDiskSize = product.data?.hardDiskSize
        newProduct.strapColour = product.data?.strapColour
        newProduct.generation = product.data?.generation
        newProduct.price = product.data?.price
        newProduct.year = Int16(product.data?.year ?? 0)

        saveContext()
        print("✅ Product saved")
    }

    // MARK: - Fetch All Products (Read)
    func fetchAllProducts() -> [ProductEntity] {
        let request: NSFetchRequest<ProductEntity> = ProductEntity.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }

    // MARK: - Update Product
    func updateProduct(withId id: String, newData: APIModel) {
        let request: NSFetchRequest<ProductEntity> = ProductEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)

        if let product = try? context.fetch(request).first {
            product.name = newData.name
            product.dataColor = newData.data?.dataColor
            product.dataCapacity = newData.data?.dataCapacity
            product.dataPrice = newData.data?.dataPrice ?? 0
            product.descriptionText = newData.data?.description
            product.capacityGB = newData.data?.capacityGB ?? 0.0
            product.capacity = newData.data?.capacity
            product.color = newData.data?.color
            product.screenSize = newData.data?.screenSize ?? 0
            product.caseSize = newData.data?.caseSize
            product.cpuModel = newData.data?.cpuModel
            product.dataGeneration = newData.data?.dataGeneration
            product.hardDiskSize = newData.data?.hardDiskSize
            product.strapColour = newData.data?.strapColour
            product.generation = newData.data?.generation
            product.price = newData.data?.price
            product.year = Int16(newData.data?.year ?? 0)

            saveContext()
            print("Product updated")
        } else {
            print("Product not found for update")
        }
    }

    // MARK: - Delete Product
    func deleteProduct(withId id: String) {
        let request: NSFetchRequest<ProductEntity> = ProductEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)

        if let product = try? context.fetch(request).first {
            context.delete(product)
            print(product)
            saveContext()
            print("Product deleted")
        } else {
            print("Product not found for deletion")
        }
    }

    // MARK: - Delete All Products
    func deleteAllProducts() {
        let request: NSFetchRequest<ProductEntity> = ProductEntity.fetchRequest()
        if let products = try? context.fetch(request) {
            for product in products {
                context.delete(product)
            }
            saveContext()
            print("All products deleted")
        }
    }

    // MARK: - Helper to Save
    private func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Failed to save context: \(error)")
            }
        }
    }
}

