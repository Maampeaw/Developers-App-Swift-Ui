//
//  CardModel.swift
//  Developers-Swift-Ui-Master-clas
//
//  Created by Mark Amoah on 22/08/2025.
//
import Foundation
import SwiftUI

struct Card: Identifiable {
    let id: UUID = UUID()
    let title: String
    let headline: String
    let imageName: String
    let callToAction: String
    let message: String
    let gradientColors: [Color]
}
