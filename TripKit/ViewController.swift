//
//  ViewController.swift
//  TripKit
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit

class ViewController: UIViewController {
    let currencies: [(code: String, rate: Double, symbol: String)] = [
        ("USD", 1350.0, "$"),
        ("JPY", 9.3, "¥"),
        ("EUR", 1500.0, "€")
    ]

    
    @IBOutlet weak var txtWon: UITextField!
    @IBOutlet weak var lblResult: UILabel!
    @IBOutlet weak var lblRate: UILabel!
    @IBAction func changeCurrency(_ sender: UISegmentedControl) {
        let c = currencies[segCurrency.selectedSegmentIndex]
        lblRate.text = "1 \(c.code) = \(c.rate)원 기준"
    }
    @IBOutlet weak var segCurrency: UISegmentedControl!
    @IBAction func calcExchange(_ sender: UIButton) {
        let text = txtWon.text ?? ""
        
        if (text == "") {
            lblResult.text = "금액을 입력해주세요."
            lblResult.textColor = .red
            return
        }
        
        guard let won = Double(text), won > 0 else {
            lblResult.text = "금액을 숫자로만 입력해주세요."
            lblResult.textColor = .red
            return
        }
        
        let c = currencies[segCurrency.selectedSegmentIndex]
        let result = won / c.rate
        lblResult.text = String(format: "%@ %.2f", c.symbol, result)
        lblResult.textColor = .white
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

