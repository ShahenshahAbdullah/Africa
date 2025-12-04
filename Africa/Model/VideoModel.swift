//
//  VideoModel.swift
//  Africa
//
//  Created by Murad on 9/2/25.
//

import Foundation

struct Video : Codable , Identifiable {
    let id : String
    let name: String
    let headline: String
    
    // Computer Property
    var thumbnail: String {
        "video-\(id)"
    }
    
}
