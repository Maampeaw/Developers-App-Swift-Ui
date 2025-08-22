//
//  ContentView.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var isLaunching: Bool = true
    var body: some View {
        Group{
            if isLaunching {
              LaunchDesign(isLaunching: $isLaunching)
                    
            }else{
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text("Hello, world!")
                }
                .padding()
            }
        }
        
    }
}

#Preview {
    ContentView()
}
