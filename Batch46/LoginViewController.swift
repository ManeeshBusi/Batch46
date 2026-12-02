//
//  LoginViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//

import UIKit

class LoginViewController: UIViewController {
    
    //Properties
    
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var messageTL: UILabel!
    @IBOutlet weak var loginButton: UIButton!
    
    @IBAction func textChanged(_ sender: UITextField) {
        let email = emailTF.text ?? ""
        let password = passwordTF.text ?? ""
        
        let isEmailValid = validateEmail(email: email)
        let isPasswordValid = password.count >= 8
        print("Password 1 \(isPasswordValid) \(password.count)")
        
        loginButton.isEnabled = isEmailValid && isPasswordValid
        
        if !email.isEmpty && !isEmailValid {
            messageTL.text = "Invalid email address"
            messageTL.textColor = .red
        } else if !password.isEmpty && !isPasswordValid {
            messageTL.text = "Password must have at least 8 characters"
            messageTL.textColor = .red
        } else {
            messageTL.text = ""
        }
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loginButton.isEnabled = false
        messageTL.text = ""
        // Do any additional setup after loading the view.
    }
    
    //    @IBAction func loginAction(_ sender: Any) {
    //        guard let password = passwordTF.text, let email = emailTF.text, password.count > 0, email.count > 0 else{
    //            return
    //        }
    //
    //        if !validate(email: emailTF.text ?? "", password: passwordTF.text ?? ""){
    //            print("Invalid credentials. Please try again.")
    //        }
    //
    //        let secondVC = self.storyboard?.instantiateViewController(withIdentifier: "LoadView") as? LoadViewController
    //
    //        if let secondVC=secondVC{
    //            self.navigationController?.pushViewController(secondVC, animated: true)
    //        }else{print("navigation failed")}
    //    }
    //
    //    func validate(email: String, password: String) -> Bool{
    //        guard !email.isEmpty, !password.isEmpty else{
    //            return false
    //        }
    //
    //        return true
    //    }
    
    @IBAction func loginAction(_ sender: Any) {
        messageTL.text = "Welcome!"
        messageTL.textColor = .green
        
        let secondVC = self.storyboard?.instantiateViewController(withIdentifier: "AssignmentsView") as? AssignmentsViewController
        print("HERE")
        if let secondVC=secondVC{
            self.navigationController?.pushViewController(secondVC, animated: true)
        }else{print("navigation failed")}
        print("HERE2")
    }
    
    
    func validateEmail(email: String) -> Bool{
        guard let atIndex = email.firstIndex(of: "@") else {
            return false
        }
        
        let afterAt = email.index(after: atIndex)
        
        return email[afterAt...].contains(".")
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
