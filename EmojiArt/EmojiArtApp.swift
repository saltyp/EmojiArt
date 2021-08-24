//
//  EmojiArtApp.swift
//  EmojiArt
//
//  Created by TrishDan on 8/22/21.
//

import SwiftUI

@main
struct EmojiArtApp: App {
    var body: some Scene {
        WindowGroup {
            EmojiArtDocumentView(document: EmojiArtDocument())
        }
    }
}
