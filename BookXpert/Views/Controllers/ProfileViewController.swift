//
//  ProfileViewController.swift
//  BookXpert
//
//  Created by chetu on 18/04/25.
//

import UIKit
import FirebaseAuth

class ProfileViewController: UIViewController {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var lblId: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var logout: UIButton!
    @IBOutlet weak var edit: UIButton!
    @IBOutlet weak var delete: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        self.imageView.layer.cornerRadius = self.imageView.frame.height / 2
        self.logout.layer.cornerRadius = 10
        self.delete.layer.cornerRadius = 10
        self.edit.layer.cornerRadius = self.edit.frame.height / 2
        fetchData()
        fetchingImgURL()
        
        
    }
    
    @IBAction func logOutAction(_ sender: Any) {
        let firebaseAuth = Auth.auth()
        do {
            try firebaseAuth.signOut()
            self.navigationController?.popViewController(animated: true)
        } catch let signOutError as NSError {
            print("Error signing out: %@", signOutError)
        }
    }
    
    @IBAction func btnDeleteData(_ sender: Any) {
        CoredataManager.shared.deleteAllUsers()
    }
    
    
    
    @IBAction func btnEdit(_ sender: Any) {
    
        let alert = UIAlertController(title: "Image Picker", message: "Please choose one for image picking", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Camera", style: UIAlertAction.Style.default, handler: { _ in
            if(UIImagePickerController.isSourceTypeAvailable(.camera))
            {
                let myPickerController = UIImagePickerController()
                myPickerController.delegate = self
                myPickerController.allowsEditing = true
                myPickerController.sourceType = .camera
                self.present(myPickerController, animated: true, completion: nil)
            }
            else
            {
                let actionController: UIAlertController = UIAlertController(title: "Camera is not available",message: "", preferredStyle: .alert)
                let cancelAction: UIAlertAction = UIAlertAction(title: "OK", style: .cancel) { action -> Void  in
                    print("Cancle")
                }
                actionController.addAction(cancelAction)
                self.present(actionController, animated: true, completion: nil)
            }
        }))
        alert.addAction(UIAlertAction(title: "Gallery",
                                      style: UIAlertAction.Style.default,
                                      handler: {(_: UIAlertAction!) in
            let imagePickerVC = UIImagePickerController()
                imagePickerVC.delegate = self
                imagePickerVC.sourceType = .photoLibrary
                imagePickerVC.allowsEditing = true
                self.present(imagePickerVC, animated: true)
        }))
        
        DispatchQueue.main.async {
            self.present(alert, animated: false, completion: nil)
        }
        
    }
    
    
    func fetchData(){
        if let user = CoredataManager.shared.fetchUser() {
            print("Name: \(user.name ?? "N/A")")
            print("Email: \(user.email ?? "N/A")")
            print("Image URL: \(user.image ?? "N/A")")
            
            self.lblId.text = "\(user.id ?? "")"
            self.lblName.text = user.name
            self.lblEmail.text = user.email
        }
    }
    func fetchingImgURL() {
        if let user = CoredataManager.shared.fetchUser(),
           let imageURLString = user.image,
           let url = URL(string: imageURLString) {
            
            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url),
                   let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self.imageView.image = image
                    }
                }
            }
        }
    }
    
}
extension ProfileViewController: UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imageView.image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage
        picker.dismiss(animated: true, completion: nil)
    }
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}
