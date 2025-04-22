//
//  WelcomeModel.swift
//  BookXpert
//
//  Created by chetu on 17/04/25.
//
// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let welcome = try? JSONDecoder().decode(Welcome.self, from: jsonData)

import Foundation

struct APIModel: Codable {
    var id, name: String
    var data: DataClass?
}

struct DataClass: Codable {
    var dataColor, dataCapacity: String?
    var capacityGB: Double?
    var dataPrice: Double?
    var dataGeneration: String?
    var year: Int?
    var cpuModel, hardDiskSize, strapColour, caseSize: String?
    var color, description, capacity: String?
    var screenSize: Double?
    var generation, price: String?

    enum CodingKeys: String, CodingKey {
        case dataColor = "color"
        case dataCapacity = "capacity"
        case capacityGB = "capacity GB"
        case dataPrice = "price"
        case dataGeneration = "generation"
        case year
        case cpuModel = "CPU model"
        case hardDiskSize = "Hard disk size"
        case strapColour = "Strap Colour"
        case caseSize = "Case Size"
        case color = "Color"
        case description = "Description"
        case capacity = "Capacity"
        case screenSize = "Screen size"
        case generation = "Generation"
        case price = "Price"
    }
}

typealias APIModelType = [APIModel]

extension ProductEntity {
    func toAPIModel() -> APIModel {
        return APIModel(
            id: self.id ?? "",
            name: self.name ?? "",
            data: DataClass(
                dataColor: self.dataColor,
                dataCapacity: self.dataCapacity,
                capacityGB: self.capacityGB,
                dataPrice: self.dataPrice,
                dataGeneration: self.dataGeneration,
                year: Int(self.year),
                cpuModel: self.cpuModel,
                hardDiskSize: self.hardDiskSize,
                strapColour: self.strapColour,
                caseSize: self.caseSize,
                color: self.color,
                description: self.descriptionText,
                capacity: self.capacity,
                screenSize: self.screenSize,
                generation: self.generation,
                price: self.price
            )
        )
    }
}
