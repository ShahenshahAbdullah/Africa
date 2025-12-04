import SwiftUI

struct ContentView: View {
    // MARK: PROPERTIES
    let animals: [Animal] = Bundle.main.decode("animals.json")
    
    @State private var isGridViewActive: Bool = false
    @State private var gridLayout: [GridItem] = [GridItem(.flexible())]
    @State private var gridColumn: Int = 1
    
    // MARK: - BODY
    var body: some View {
        NavigationView {
            Group {
                if !isGridViewActive {
                    List {
                        CoverImageView()
                            .frame(height: 300)
                            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        
                        ForEach(animals) { animal in
                            NavigationLink(destination: AnimalDetailView(animal: animal)) {
                                AnimalListItemView(animal: animal)
                            }//Link
                        }// Loop
                        
                        CreditsView()
                            .modifier(CenterModifier())
                    }// List
                } else {
                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVGrid(columns: gridLayout, alignment: .center, spacing: 10) {
                            ForEach(animals) { animal in
                                NavigationLink(destination: AnimalDetailView(animal: animal)) {
                                    AnimalGridItemView(animal: animal)
                                }
                            }
                        }
                        .padding(10)
                        .animation(.easeIn, value: gridColumn)
                    }
                }
            }
            .navigationBarTitle("Africa", displayMode: .large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        // LIST BUTTON
                        Button(action: {
                            print("List view is activated")
                            isGridViewActive = false
                        }) {
                            Image(systemName: "square.fill.text.grid.1x2")
                                .font(.title2)
                                .foregroundColor(isGridViewActive ? .primary : .accentColor)
                        }
                        
                       
                        Button(action: {
                            print("Grid button pressed")
                            
                           
                            isGridViewActive = true
                            
                            // Column change
                            let newColumn = gridColumn % 3 + 1
                            gridColumn = newColumn
                            gridLayout = Array(repeating: GridItem(.flexible()), count: newColumn)
                            
                            print("Grid view activated with \(newColumn) columns")
                        }) {
                            Image(systemName: gridButtonIcon)
                                .font(.title2)
                                .foregroundColor(isGridViewActive ? .accentColor : .primary)
                        }
                    }
                }
            }
        }
        .onAppear {
            // Initial state
            print("App started")
            print("Default view: List")
        }
    }
    
    // Grid Buton icon
    var gridButtonIcon: String {
        if isGridViewActive {
            // Grid
            switch gridColumn {
            case 1: return "square.grid.2x2"
            case 2: return "square.grid.3x2"
            case 3: return "rectangle.grid.1x2"
            default: return "square.grid.2x2"
            }
        } else {
            // List view default icon
            return "square.grid.2x2"
        }
    }
}

#Preview {
    ContentView()
}
