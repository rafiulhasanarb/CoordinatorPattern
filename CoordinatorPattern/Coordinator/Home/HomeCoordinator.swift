//
//  HomeCoordinator.swift
//  CoordinatorPattern
//
//  Created by Rafiul Hasan on 1/11/26.
//

import UIKit

class HomeCoordinator {
    
    var window: UIWindow?
    
    init(window: UIWindow?) {
        self.window = window
    }
    
    func start() {
        window?.rootViewController = HomeViewController.getViewController()
        window?.makeKeyAndVisible()
    }
}
