//
//  CustomColors.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

import SwiftUI

extension Color {
    init(hex: UInt) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}

public enum Theme {
    // MARK: Colours
    static let ink           = Color(hex: 0x14101A) // #14101A — app background, every screen
    static let surface       = Color(hex: 0x21172C) // #21172C — cards, segmented track, search field
    static let crimson       = Color(hex: 0xC81E3A) // #C81E3A — buttons, selected segment/tab, Movie/TV badge
    static let gold          = Color(hex: 0xE8B64C) // #E8B64C — score badge ONLY, nothing else
    static let textPrimary   = Color(hex: 0xFFF7F0) // #FFF7F0 — titles and body on ink
    static let textSecondary = Color(hex: 0xCBB8C2) // #CBB8C2 — genres, dates, captions

    // MARK: Spacing & shape
    static let screenPadding: CGFloat = 16
    static let gridGap: CGFloat = 12
    static let sectionGap: CGFloat = 24
    static let posterCorner: CGFloat = 14 // posters are 2:3, always
    static let cardCorner: CGFloat = 16
}
