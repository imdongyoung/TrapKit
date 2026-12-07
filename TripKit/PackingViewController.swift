//
//  PackingViewController.swift
//  TripKit
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit

class PackingViewController: UIViewController {

    @IBOutlet var switches: [UISwitch]!
    @IBOutlet weak var lblProgress: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        updateProgress()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
        updateProgress()
    }
    
    func updateProgress() {
        let done = switches.filter { $0.isOn }.count
        let total = switches.count
        
        if (done == total) {
            lblProgress.text = "준비 완료! 즐거운 여행되세요!"
            lblProgress.textColor = .systemGreen
        } else {
            lblProgress.text = "\(done) / \(total) 준비됨"
            lblProgress.textColor = .tintColor
        }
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
