//
//  PlayFile.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//

import AVFoundation

var audioPlayer: AVAudioPlayer?

func playSound(sound: String, type: String){
    let soundFile = Bundle.main.path(forResource: sound, ofType: type)
    do{
        if let soundFile = soundFile {
            audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: soundFile))
            audioPlayer?.play()
        }
        
        
    } catch{
        print("Could not play audio file")
    }
}
