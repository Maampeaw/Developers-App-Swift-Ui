//
//  CardView.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//

import SwiftUI

struct CardView: View {
    //MARK: Properties
    let cardData: Card
    let haptics = UIImpactFeedbackGenerator(style: .medium)
    @State private var fadeIn: Bool = false
    @State private var moveDownwards: Bool = false
    @State private var showAlert: Bool = false
    
    
    
    var body: some View {
            ZStack{
                Image(cardData.imageName)
                    .opacity(fadeIn ? 1.0 : 0.0)
                VStack{
                    Group{
                        Text(cardData.title)
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.white)
                        Text(cardData.message)
                            .fontWeight(.light)
                            .foregroundColor(Color.white)
                            .italic()
                    }
                    .offset(y: moveDownwards ? 0 : -80)
                    Spacer()
                    Button {
                        playSound(sound:  "sound-chime", type: "mp3" )
                        haptics.impactOccurred()
                        self.showAlert.toggle()
                    } label: {
                        HStack{
                            Text(cardData.callToAction)
                                .fontWeight(.heavy)
                            Image(systemName: "arrow.right.circle")
                        }
                        .padding()
                        .accentColor(.white)
                        .background(LinearGradient(gradient: Gradient(colors: cardData.gradientColors), startPoint: .leading, endPoint: .trailing))
                        .clipShape(Capsule())
                        .shadow(color: Color("ColorShadow"), radius: 6, x:0, y: 3)
                        .offset(y: moveDownwards ? 0 : 80)
                        
                       
                    }

                }
                .padding()
            }
            .frame(width: 350, height: 545,)
            .background(LinearGradient(gradient: Gradient(colors: cardData.gradientColors), startPoint: .top, endPoint: .bottom))
            .cornerRadius(16)
            .shadow(radius: 8)
            .onAppear{
                withAnimation(.linear(duration: 1.2)) {
                    self.fadeIn.toggle()
                }
                withAnimation(.linear(duration: 0.8)) {
                    self.moveDownwards.toggle()
                }


            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text(cardData.title), message: Text(cardData.message), dismissButton: .default(Text("OK")))
            }
            
       
    }
}

#Preview {
    let cardData = cardData.first!
    CardView(cardData: cardData)
}
