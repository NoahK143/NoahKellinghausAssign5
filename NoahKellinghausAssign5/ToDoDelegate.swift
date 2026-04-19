//
//  ToDoDelegate.swift
//  NoahKellinghausAssign5
//
//  Created by Kellinghaus, Noah M. on 4/18/26.
//

import UIKit

protocol ToDoDelegate: AnyObject {
    func didSaveWithDelegate(item: String)
}
