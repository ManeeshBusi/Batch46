//
//  TipCalculatorViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//

import UIKit

class TipCalculatorViewController: UIViewController {

    @IBOutlet weak var billTextField: UITextField!
    @IBOutlet weak var tipSegment: UISegmentedControl!
    @IBOutlet weak var errorLabel: UILabel!

    var tip = 0.0
    var total = 0.0
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        errorLabel.text = ""
        tipSegment.selectedSegmentIndex = 1
        
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false

        view.addGestureRecognizer(tapGesture)
    }

    @IBAction func calculateTapped(_ sender: UIButton) {

        let text = billTextField.text ?? ""

        guard let bill = Double(text), bill.isFinite, bill > 0 else {
            errorLabel.text = "Enter a valid bill amount"
            return
        }

        let percentages = [0.10, 0.15, 0.20]
        let percentage = percentages[tipSegment.selectedSegmentIndex]

        let tip = bill * percentage
        let total = bill + tip

        if let resultVC = storyboard?
            .instantiateViewController(withIdentifier: "ResultView")
            as? ResultViewController {

            resultVC.tip = tip
            resultVC.total = total

            navigationController?.pushViewController(
                resultVC,
                animated: true
            )
        }
    }

}
