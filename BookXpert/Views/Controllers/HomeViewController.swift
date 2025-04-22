//
//  HomeViewController.swift
//  BookXpert
//
//  Created by chetu on 18/04/25.

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var tableProducts: UITableView!

    private var viewModel = HomeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableProducts.delegate = self
        tableProducts.dataSource = self
        tableProducts.estimatedRowHeight = 100
        tableProducts.rowHeight = UITableView.automaticDimension

        setupBindings()
        viewModel.fetchData()
    }
  
    
    private func setupBindings() {
        viewModel.onDataUpdated = { [weak self] in
            self?.tableProducts.reloadData()
        }
        
        viewModel.onError = { error in
            print("Error fetching data: \(error)")
        }
    }
}

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableProducts.dequeueReusableCell(withIdentifier: "HomeTableViewCell", for: indexPath) as! HomeTableViewCell
        
        let product = viewModel.products[indexPath.row]
        cell.lblName.text = product.name
        cell.lblD.text = product.id
        
        let isExpanded = viewModel.isExpanded(indexPath: indexPath)
        cell.viewBackground.isHidden = !isExpanded
        cell.lbldataColor.text = "DataColor:- "+(product.data?.dataColor ?? "N/A")
        cell.lbldataCapacity.text = "DataCapacity:- "+(product.data?.dataCapacity ?? "N/A")
        cell.lbldataprice.text = "Price:- "+(String(product.data?.dataPrice ?? 0))
        cell.lblDescripthin.text = "Description:- "+(product.data?.description ?? "N/A")
        cell.lblCapacityGb.text = "CapacityGb:- "+(String(product.data?.capacityGB ?? 0))
        cell.lblCapacity.text = "Capacity:- "+(product.data?.capacity ?? "N/A")
        cell.lblColor.text = "Color:- "+(product.data?.color ?? "N/A")
        cell.lblScreenSize.text = "ScreenSize:- "+(String(product.data?.screenSize ?? 0))
        cell.lblcaseSize.text = "CaseSize:- "+(product.data?.caseSize ?? "N/A")
        cell.lblcpumodel.text = "CPUModel:- "+(product.data?.cpuModel ?? "N/A")
        cell.lbldataGEneration.text = "DataGeneration:- "+(product.data?.dataGeneration ?? "N/A")
        cell.lblhardiskSize.text = "HardDiskSize:- "+(product.data?.hardDiskSize ?? "N/A")
        cell.lblstrapColor.text = "StrapColor:- "+(product.data?.strapColour ?? "N/A")
        cell.lblGeneration.text = "Generation:- "+(product.data?.generation ?? "N/A")
        cell.lblPrice.text = "Price:- "+(product.data?.price ?? "N/A")
        cell.lblyear.text = "Year:- "+(String(product.data?.year ?? 0000))
        cell.onButtonTapped = { [weak self] in
            guard let self = self else { return }
            self.viewModel.toggleExpanded(at: indexPath)
            tableView.reloadRows(at: [indexPath], with: .automatic)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { _, _, completionHandler in
            let product = self.viewModel.products[indexPath.row]
            CoredataManager.shared.deleteProduct(withId: product.id)
            self.viewModel.products.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completionHandler(true)
        }

        let updateAction = UIContextualAction(style: .normal, title: "Update") { _, _, completionHandler in
            var updatedProduct = self.viewModel.products[indexPath.row]
            updatedProduct.name = "Updated Name"
            CoredataManager.shared.updateProduct(withId: updatedProduct.id, newData: updatedProduct)
            self.viewModel.products[indexPath.row] = updatedProduct
            tableView.reloadRows(at: [indexPath], with: .automatic)
            completionHandler(true)
        }

        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    

}
