//
//  AddViewController.swift
//  NoahKellinghausAssign5
//
//  Created by Kellinghaus, Noah M. on 4/18/26.
//

import UIKit

class AddViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    var mainVC: MainViewController?
    weak var delegate: ToDoDelegate?
    
    @IBOutlet var inputField: UITextField!
    
    @IBAction func cancel(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func saveProperty(_ sender: Any) {
        if let text = inputField.text, !text.isEmpty {
            mainVC?.toDoList.append("\(text) (via Property)")
            mainVC?.toDoTableView.reloadData()
            navigationController?.popViewController(animated: true)
        }
    }
    
    @IBAction func saveDelegate(_ sender: Any) {
        if let text = inputField.text, !text.isEmpty {
            delegate?.didSaveWithDelegate(item: "\(text) (via Delegate)")
            navigationController?.popViewController(animated: true)
        }
    }
    
    @IBAction func saveNotification(_ sender: Any) {
        if let text = inputField.text, !text.isEmpty {
            let data = ["item": "\(text) (via Notification)"]
            NotificationCenter.default.post(name: NSNotification.Name("NewItem"), object: nil, userInfo: data)
            navigationController?.popViewController(animated: true)
        }
    }
}
