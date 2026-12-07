//
//  ExploreViewController.swift
//  TripKit
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit
import WebKit

class ExploreViewController: UIViewController {
    let sites = [
        "https://www.tripadvisor.co.kr/Restaurants",
                "https://www.tripadvisor.co.kr/Attractions"
    ]
    @IBAction func changeSite(_ sender: UISegmentedControl) {
        loadSite(index: sender.selectedSegmentIndex)
    }
    
    @IBOutlet weak var webView: WKWebView!
    override func viewDidLoad() {
        super.viewDidLoad()
        loadSite(index: 0)
        // Do any additional setup after loading the view.
    }
    
    func loadSite(index: Int) {
        guard let url = URL(string: sites[index]) else {
            return
        }
        webView.load(URLRequest(url: url))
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
