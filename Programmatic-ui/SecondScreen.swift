//
//  SecondScreenViewController.swift
//  Programmatic-ui
//
//  Created by Bright Mukonesi on 07/09/2025.
//

import UIKit

class SecondScreen: UIViewController, UITableViewDelegate {
    var tableView = UITableView()
    var videos: [Video] = []
    
    struct Cells{
        static let videoCell = "VideoCell"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Liked videos"
        videos = fetchData()
        configureTableView()
        view.backgroundColor = .systemBackground
    }
    
    func configureTableView(){
        view.addSubview(tableView)
        
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.rowHeight = 100
        tableView.register(VideoCell.self, forCellReuseIdentifier: Cells.videoCell)
        tableView.pin(to: view)
    }
    
}
extension SecondScreen: UITabBarDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        videos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.videoCell) as! VideoCell
        let video = videos[indexPath.row]
        cell.set(video: video)
        
        return cell
    }
    
    
}
extension SecondScreen{
    func fetchData() -> [Video] {
        let video1 = Video(image: Images.yt1!, title: "How to do this better")
        let video2 = Video(image: Images.yt2!, title: "The 7 ways to hear better")
        let video3 = Video(image: Images.yt3!, title: "This was not real in practice")
        let video4 = Video(image: Images.yt4!, title: "Love always wins")
        let video5 = Video(image: Images.yt5!, title: "I love this song")
        let video6 = Video(image: Images.yt6!, title: "Teach me your ways")
        let video7 = Video(image: Images.yt7!, title: "The greatest command is love")
        let video8 = Video(image: Images.yt8!, title: "Happy are those who mourn...")
        let video9 = Video(image: Images.yt9!, title: "I cannot believe this happened")
        let video10 = Video(image: Images.yt10!, title: "Trip Lee vs lecrae")
        let video11 = Video(image: Images.yt11!, title: "Worship songs to lighten you")
        let video12 = Video(image: Images.yt12!, title: "The good approach")
        
        return [video1,video2,video3, video4,video5, video6, video7, video8, video9, video10, video11, video12]
    }
}
