//
//  MovieViewController.swift
//  MovieDB
//
//  Created by Maneesh Busi on 12/10/26.
//

import UIKit

class BackgroundViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func buttonTapped(_ sender: UIButton) {
        let color = sender.configuration?.baseBackgroundColor
        view.backgroundColor = color
    }
    
    
}
