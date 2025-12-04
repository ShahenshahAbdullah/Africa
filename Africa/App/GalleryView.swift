//
//  GalleryView.swift
//  Africa
//
//  Created by Murad on 8/10/25.
//

import SwiftUI

struct GalleryView: View {
    
    //MARK: PROPERTIES
    
    @State private var selectedAnimal: String = "lion"
    
    let animals : [Animal] = Bundle.main.decode("animals.json")
    let haptics = UIImpactFeedbackGenerator(style: .medium)
    
    
    
    // simple grid Defination
    
//    let gridLayout:[GridItem] = [
//        
//        GridItem(.flexible()),
//        GridItem(.flexible()),
//        GridItem(.flexible())
//    ]
    
    // Efficien Grid Defination
    
 //   let gridLayout : [GridItem] = Array(repeating: GridItem(.flexible()), count: 3)
    
    // Dynamic Grid Layout
    @State private var gridLayout: [GridItem] = [GridItem(.flexible())]
    @State private var gridColumn : Double = 3.0
    
    func gridSwitch (){
        gridLayout = Array(repeating: .init(.flexible()), count: Int(gridColumn))
    }
    
    
    //MARK: VIEW
    
    var body: some View {
        ScrollView(.vertical,showsIndicators: false) {
            
            VStack (alignment: .center, spacing: 30) {
                
          //  mark: image
                
                Image(selectedAnimal)
                    .resizable()
                    .scaledToFit()
                    .clipShape(.circle)
                    .overlay(Circle().stroke(Color.white,lineWidth:8))
                
                // MARK: Slider
                Slider(value: $gridColumn,in : 2...4, step : 1)
                    .padding(.horizontal)
//                    .onChange(of: gridColumn,perform: {
//                        value in gridSwitch()
//                    })
                    .onChange(of: gridColumn) {
                        withAnimation(.easeIn(duration: 0.3)){
                            gridSwitch()
                        }
                    }
                    
                // MARK: GRID
                LazyVGrid(columns: gridLayout, alignment: .center,spacing: 10) {
                    
                    ForEach(animals) { item in
                        
                        Image(item.image)
                            .resizable()
                            .scaledToFit()
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white,lineWidth: 1))
                            .onTapGesture {
                                selectedAnimal = item.image
                                haptics.impactOccurred()
                            }
                        
                    }//Loop
                }// GRID
                //.animation(.easeIn)
                
                .onAppear(perform: {
                    gridSwitch()
                })
            }//VSTACK
            
        }//: Scroll
        .frame(maxWidth: .infinity,maxHeight: .infinity)
        .background(MotionAnimationView())
    }
}

#Preview {
    GalleryView()
}
