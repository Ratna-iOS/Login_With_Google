//
//  LoginViewController.swift
//  BookXpert
//
//  Created by chetu on 17/04/25.
//

import UIKit
import FirebaseCore
import FirebaseAuth
import GoogleSignIn

class LoginViewController: UIViewController {
    
    private var signInButton = GIDSignInButton()
    
    @IBOutlet weak var lbl: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        signInButton.addAction(UIAction(handler: { [weak self] _ in
            self?.googleSignIn()
        }), for: .touchUpInside)
        view.addSubview(signInButton)
        signInButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            signInButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -150),
            signInButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            signInButton.heightAnchor.constraint(equalToConstant: 50),
            signInButton.widthAnchor.constraint(equalToConstant: 150)
        ])
        
    }
    
    private func googleSignIn() {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        GIDSignIn.sharedInstance.signIn(withPresenting: self) { [weak self] result, error in
            if let error {
                print("Error", error)
                return
            }
            
            guard let user = result?.user,
                  let idToken = user.idToken?.tokenString
            else {
                print("Invalid user profile")
                return
            }
            
            let credential = GoogleAuthProvider.credential(withIDToken: idToken,
                                                           accessToken: user.accessToken.tokenString)
            
            Auth.auth().signIn(with: credential) { result, error in
                guard let user = result?.user else {
                    print("User not found")
                    return
                }
                
                CoredataManager.shared.saveUser(
                    id: user.uid,
                    name: user.displayName ?? "No Name",
                    email: user.email ?? "No Email",
                    image: user.photoURL?.absoluteString ?? ""
                )
                
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                let nextViewController = storyBoard.instantiateViewController(withIdentifier: "TabbarViewController") as! TabbarViewController
                self?.navigationController?.pushViewController(nextViewController, animated: true)
            }
            
        }
    }
    
}

