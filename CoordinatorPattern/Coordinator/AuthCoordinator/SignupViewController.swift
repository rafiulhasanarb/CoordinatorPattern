//
//  SignupViewController.swift
//  CoordinatorPattern
//
//  Created by Rafiul Hasan on 1/10/26.
//

import UIKit

class SignupViewController: UIViewController {

    var signupDoneAction: ( () -> Void )?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        title = "Signup"
    }
    
    class func getViewController() -> UIViewController {
        let storyboard = UIStoryboard(name: "Auth", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "SignupViewController") as! SignupViewController
        return vc
    }

    @IBAction func signupDoneTapped(_ sender: Any) {
        signupDoneAction?()
    }
}
