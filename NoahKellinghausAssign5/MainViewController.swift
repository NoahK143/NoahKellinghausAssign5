//
//  ViewController.swift
//  NoahKellinghausAssign5
//
//  Created by Kellinghaus, Noah M. on 4/18/26.
//

import UIKit

class MainViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, ToDoDelegate {
    
    var toDoList = [String]()
    @IBOutlet weak var toDoTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        toDoTableView.dataSource = self
        toDoTableView.delegate = self
        
        NotificationCenter.default.addObserver(self, selector: #selector(handleNotification(_:)), name: NSNotification.Name("NewItem"), object: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination as? AddViewController {
            vc.mainVC = self
            vc.delegate = self
        }
    }
    
    func didSaveWithDelegate(item: String) {
        updateTable(item: item)
    }
    
    func addViewControllerDidCancel(_ vc: UIViewController) {}
    
    @objc func handleNotification(_ notification: Notification) {
        if let userInfo = notification.userInfo, let item = userInfo["item"] as? String {
            updateTable(item: item)
        }
    }
    
    func updateTable(item: String) {
        toDoList.append(item)
        toDoTableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return toDoList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = toDoList[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            toDoList.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: UITableView.RowAnimation.fade)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let cell = tableView.cellForRow(at: indexPath) {
            if cell.accessoryType == .checkmark {
                cell.accessoryType = .none
            } else {
                cell.accessoryType = .checkmark
            }
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }

}

