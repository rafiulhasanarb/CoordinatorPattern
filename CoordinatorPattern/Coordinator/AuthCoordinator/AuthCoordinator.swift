//
//  AuthCoordinator.swift
//  CoordinatorPattern
//
//  Created by Rafiul Hasan on 1/10/26.
//

import UIKit

class AuthCoordinator {
    
    var window: UIWindow?
    var authenticationDoneAction: ( () -> Void )?
    
    init(window: UIWindow? = nil) {
        self.window = window
    }
    
    func start() {
        window?.rootViewController = getDesiredVC()
        window?.makeKeyAndVisible()
    }
    
    func getDesiredViewController() -> UIViewController {
        if !UserDefaults.standard.bool(forKey: "New_User") {
            return LoginViewController()
        } else {
            return SignupViewController()
        }
    }
    
    func getDesiredVC() -> UIViewController {
            if !UserDefaults.standard.bool(forKey: "New_User") {
                let vc = LoginViewController.getViewController()
                vc.signUpAction = { [weak self] in
                    self?.loadSignup()
                }
                return vc
            } else {
                return SignupViewController.getViewController()
            }
        }
        
    func loadSignup() {
        let vc = SignupViewController.getViewController()
        vc.signupDoneAction = { [weak self] in
            self?.authenticationDoneAction?()
        }
        
        window?.rootViewController = vc
        window?.makeKeyAndVisible()
    }
}
