//
//  ContentView.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//

import SwiftUI

struct ContentView: View {
    //MARK: Properties
    @State private var isLaunching: Bool = true
    var body: some View {
        Group{
            if isLaunching {
              LaunchDesign(isLaunching: $isLaunching)
                    
            }else{
                ScrollView(.horizontal, showsIndicators: false){
                    HStack(alignment: .center, spacing: 20) {
                        ForEach(cardData) { item in
                            CardView(cardData: item)
                        }
                    }
                    .padding(20)
                }
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
