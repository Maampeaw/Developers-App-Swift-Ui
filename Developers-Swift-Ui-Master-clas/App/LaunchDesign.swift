//
//  LaunchDesign.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//

import Foundation
import SwiftUI

struct LaunchDesign: View {
    @Binding var isLaunching: Bool
    @State private var isAnimating: Bool = false
    public var body: some View {
        ZStack {
            Image("LaunchScreen")
                .edgesIgnoringSafeArea(.all)
           
            VStack{
                Image("logo-swift-outlined")
                     .font(.largeTitle)
                     .foregroundColor(.white)
                     .padding()
                    
                Text("Learn By Doing")
                    .font(.title)
                    .foregroundStyle(.white)
            }
            .opacity(isAnimating ? 1 : 0.2)
            .animation(.easeIn(duration: 1), value: isAnimating)
           
        }.onAppear{
            isAnimating = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.isLaunching = false
            }
        }
    }
}

#Preview {
    LaunchDesign(isLaunching: .constant(true))
}


