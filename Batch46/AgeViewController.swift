//
//  AgeViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//

import UIKit

class AgeViewController: UIViewController {
    
    @IBOutlet weak var ageTF: UITextField!
    @IBOutlet weak var messageTL: UILabel!
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false

        view.addGestureRecognizer(tapGesture)
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func checkAgeAction(_ sender: Any) {
        let ageText = ageTF.text ?? ""
        
        guard let age=Int(ageText) else{
            messageTL.text = "Numbers only"
            messageTL.textColor = .red
            return
        }
        
        guard age>=1 && age<=120 else{
            messageTL.text = "Enter a real age"
            messageTL.textColor = .red
            return
        }
        
        
        if age <= 12 {
            messageTL.text = "Child"
        } else if age <= 19 {
            messageTL.text = "Teen"
        } else {
            messageTL.text = "Adult"
        }
        
        messageTL.textColor = .white
    }
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
