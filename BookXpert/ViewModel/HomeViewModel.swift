//
//  HomeViewModel.swift
//  BookXpert
//
//  Created by chetu on 17/04/25.
//

import Foundation

class HomeViewModel {

    var products: [APIModel] = []
    var expandedIndexPaths: Set<IndexPath> = []

    var onDataUpdated: (() -> Void)?
    var onError: ((Error) -> Void)?

    func fetchData() {
        Task {
            do {
                let fetched = try await fetchObjects()
                self.products = fetched
                for product in fetched {
                    CoredataManager.shared.saveProduct(product: product)
                }
                DispatchQueue.main.async {
                    self.onDataUpdated?()
//                   let products = CoredataManager.shared.fetchAllProducts()
//                    for product in products {
//                        print(product.name, product.id, product.cpuModel)
//                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.onError?(error)
                }
            }
        }
    }

    func loadProductsFromCoreData() {
        let entities = CoredataManager.shared.fetchAllProducts()
        self.products = entities.map { $0.toAPIModel() }
        self.onDataUpdated?()
    }

    func updateProduct(at index: Int, with newProduct: APIModel) {
        guard index < products.count else { return }
        CoredataManager.shared.updateProduct(withId: newProduct.id, newData: newProduct)
        products[index] = newProduct
        onDataUpdated?()
    }

    func deleteProduct(at index: Int) {
        guard index < products.count else { return }
        let product = products[index]
        CoredataManager.shared.deleteProduct(withId: product.id)
        products.remove(at: index)
        onDataUpdated?()
    }
    

    func toggleExpanded(at indexPath: IndexPath) {
        if expandedIndexPaths.contains(indexPath) {
            expandedIndexPaths.remove(indexPath)
        } else {
            expandedIndexPaths.insert(indexPath)
        }
    }

    func isExpanded(indexPath: IndexPath) -> Bool {
        return expandedIndexPaths.contains(indexPath)
    }

    private func fetchObjects() async throws -> [APIModel] {
        guard let url = URL(string: "https://api.restful-api.dev/objects") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode([APIModel].self, from: data)
    }
}
