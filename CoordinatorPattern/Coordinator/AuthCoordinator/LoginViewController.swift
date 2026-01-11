//
//  LoginViewController.swift
//  CoordinatorPattern
//
//  Created by Rafiul Hasan on 1/10/26.
//

import UIKit

class LoginViewController: UIViewController {

    var signUpAction: ( () -> Void )?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        title = "Login"
    }
    
    class func getViewController() -> UIViewController {
        let storyboard = UIStoryboard(name: "Auth", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as! LoginViewController
        return vc
    }

    @IBAction func signUpTapped(_ sender: Any) {
        signUpAction?()
    }
}
