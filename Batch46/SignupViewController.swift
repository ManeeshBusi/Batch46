//
//  SignupViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//

import UIKit

class SignupViewController: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var fullnameTF: UITextField!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var confirmPasswordTF: UITextField!
    
    @IBOutlet weak var signupButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        fullnameTF.delegate = self
        phoneTF.delegate = self
        passwordTF.delegate = self
        confirmPasswordTF.delegate = self
        
        signupButton.isEnabled = false
        // Do any additional setup after loading the view.
    }
    
    func isValid(_ field: UITextField) -> Bool {
        
        let text = field.text ?? ""
        
        switch field {
            
        case fullnameTF:
            let name = text.trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            
            return name.filter { $0.isLetter }.count >= 3
            
        case phoneTF:
            return text.count == 10 &&
            text.allSatisfy { "0123456789".contains($0) }
            
        case passwordTF:
            return text.count >= 8 &&
            text.contains { $0.isNumber }
            
        case confirmPasswordTF:
            return !text.isEmpty &&
            text == passwordTF.text
            
        default:
            return false
        }
    }
    
    func updateBorder(_ field: UITextField){
        let text = field.text ?? ""
        
        field.layer.cornerRadius = 5
        field.layer.borderWidth = 3
        
        if text.isEmpty {
            field.layer.borderColor = UIColor.clear.cgColor
        } else if isValid(field) {
            field.layer.borderColor = UIColor.systemGreen.cgColor
        } else {
            field.layer.borderColor = UIColor.red.cgColor
        }
    }
    
    @IBAction func fieldChanged(_ sender: UITextField){
        let fields = [
            fullnameTF!,
            phoneTF!,
            passwordTF!,
            confirmPasswordTF!
        ]
        
        for field in fields {
            updateBorder(field)
        }
        
        signupButton.isEnabled = fields.allSatisfy {
            isValid($0)
        }
    }
    
    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
        
        guard textField == phoneTF else {
            return true
        }
        
        let currentText = textField.text ?? ""
        
        guard let textRange = Range(range, in: currentText) else {
            return false
        }
        
        let newText = currentText.replacingCharacters(
            in: textRange,
            with: string
        )
        
        return newText.count <= 10 &&
        newText.allSatisfy { "0123456789".contains($0) }
    }
    
    func textFieldShouldReturn(
        _ textField: UITextField
    ) -> Bool {
        
        switch textField {
            
        case fullnameTF:
            phoneTF.becomeFirstResponder()
            
        case phoneTF:
            passwordTF.becomeFirstResponder()
            
        case passwordTF:
            confirmPasswordTF.becomeFirstResponder()
            
        default:
            textField.resignFirstResponder()
        }
        
        return true
    }
    
    @IBAction func signupAction(_ sender: Any) {
        let tabVC = self.storyboard?.instantiateViewController(withIdentifier: "TabBar") as? UITabBarController
        
        if let tabVC=tabVC{
            tabVC.modalPresentationStyle = .fullScreen
            self.present(tabVC, animated: true)
        }
    }
    
    
    
}
