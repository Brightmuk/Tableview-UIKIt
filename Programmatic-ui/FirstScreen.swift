//
//  ViewController.swift
//  Programmatic-ui
//
//  Created by Bright Mukonesi on 07/09/2025.
//

import UIKit

class FirstScreen: UIViewController {
    
    let nextbutton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupButton()
        view.backgroundColor = .systemBackground
        title = "First Screen"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    func setupButton(){
        view.addSubview(nextbutton)
        nextbutton.configuration = .filled()
        nextbutton.configuration?.baseBackgroundColor = .systemBlue
        nextbutton.configuration?.title = "Next"
        
        nextbutton.addTarget(self, action: #selector(goToNextScreen), for: .touchUpInside)
        
        nextbutton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            nextbutton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextbutton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            nextbutton.widthAnchor.constraint(equalToConstant: 200),
            nextbutton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    @objc func goToNextScreen(){
        let nextScreen = SecondScreen()
        nextScreen.title = "Second Screen"
        navigationController?.pushViewController(nextScreen, animated: true)
        
    }

}

