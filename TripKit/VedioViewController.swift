//
//  VedioViewController.swift
//  TripKit
//
//  Created by 소프트웨어컴퓨터 on 12/2/26.
//

import UIKit
import AVKit

class VedioViewController: UIViewController {

    @IBAction func playJapan(_ sender: UIButton) {
        playVideo(fileName: "osaka", city: "일본")
    }
    @IBAction func playThailand(_ sender: UIButton) {
        playVideo(fileName: "bangkok", city: "태국")
    }
    @IBAction func playTaiwan(_ sender: UIButton) {
        playVideo(fileName: "taiwan", city: "대만")
    }
    
    func playVideo(fileName: String, city: String) {
        guard let path = Bundle.main.path(forResource: fileName, ofType: "mp4") else {
            return
        }
        
        let player = AVPlayer(url: URL(fileURLWithPath: path))
        let playerVC = AVPlayerViewController()
        playerVC.player = player
        
        present(playerVC, animated: true) {
            player.play()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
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
