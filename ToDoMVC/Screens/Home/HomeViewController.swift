//
//  ViewController.swift
//  ToDoMVC
//
//  Created by Enzo Henrique Botelho Romão on 06/11/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    private let homeView = HomeView()
    
    private var items: [TodoItem] = []
    
    override func loadView() {
        view = homeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Home"
        navigationController?.navigationBar.isHidden = true
        homeView.delegate = self
        
        homeView.updateItems(items)
    }

}

extension HomeViewController: HomeViewDelegate {
    func didTapPlusButton() {
        let modalVC = ModalViewController()
        modalVC.delegate = self
        modalVC.modalPresentationStyle = .pageSheet
        let customDetentIdentifier = UISheetPresentationController.Detent.Identifier("customDetent")
        let customDetent = UISheetPresentationController.Detent.custom(identifier: customDetentIdentifier) { context in
            return 280
        }
        modalVC.sheetPresentationController?.detents = [customDetent]
        present(modalVC, animated: true, completion: nil)
    }
    
    func didToggleTask(at index: Int) {
        items[index].toggleCompletion()
        homeView.updateItems(items)
    }
    
    func didDeleteTask(at index: Int) {
        items.remove(at: index)
    }
}

extension HomeViewController: ModalVCDelegate {
    func didAddNewTask(title: String) {
        let newItem = TodoItem(title: title)
        items.append(newItem)
        homeView.updateItems(items)
    }
}

