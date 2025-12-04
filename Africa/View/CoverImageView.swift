//
//  CoverImageView.swift
//  Africa
//
//  Created by Murad on 8/18/25.
//

import SwiftUI

struct CoverImageView: View {
   
    //MARK: - PROPERTIES
    let CoverImages: [CoverImage] = Bundle.main.decode("covers.json")
    
    //MARK: - BODY
    var body: some View {
        TabView {
            ForEach(CoverImages) { item in
                Image(item.name)
                    .resizable()
                    .scaledToFill()
            }// LOOP
        }// TAB END
        .tabViewStyle(PageTabViewStyle())
    }
}


// MARK: PREVIEW
#Preview (traits: .sizeThatFitsLayout) {
        CoverImageView()
        .frame(width: 400, height: 300)
}
