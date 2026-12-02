//
//  LoadViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//

import UIKit

class LoadViewController: UIViewController {
    
    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var messageTL: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        messageTL.text = ""
        // Do any additional setup after loading the view.
    }
    
    @IBAction func HomeAction(_ sender: Any) {
        //        let tabVC = self.storyboard?.instantiateViewController(withIdentifier: "TabBar") as? UITabBarController
        //
        //        if let tabVC=tabVC{
        //            tabVC.modalPresentationStyle = .fullScreen
        //            self.present(tabVC, animated: true)
        //        }
        guard let name = nameTF.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty else{
            nameTF.layer.borderColor = UIColor.red.cgColor
            nameTF.layer.borderWidth = 2
            //            nameTF.backgroundColor =/* .withAlphaComponent(0.15)*/
            
            messageTL.text = "Invalid input"
            messageTL.textColor = .red
            
            return
        }
        
        nameTF.layer.borderWidth = 0
        nameTF.backgroundColor = .white
        
        messageTL.text = "Hello, \(name)!"
        messageTL.textColor = .white
        
        view.endEditing(true)
    }
    
    
    
}
