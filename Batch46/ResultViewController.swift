//
//  ResultViewController.swift
//  Batch46
//
//  Created by Maneesh Busi on 12/1/26.
//
import UIKit

class ResultViewController: UIViewController {

    @IBOutlet weak var tipLabel: UILabel!
    @IBOutlet weak var totalLabel: UILabel!

    var tip = 0.0
    var total = 0.0

    override func viewDidLoad() {
        super.viewDidLoad()

        tipLabel.text = String(format: "$%.2f", tip)
        totalLabel.text = String(format: "$%.2f", total)
    }
}
