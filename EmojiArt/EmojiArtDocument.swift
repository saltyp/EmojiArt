//
//  EmojiArtDocument.swift
//  EmojiArt
//
//  Created by TrishDan on 8/22/21.
//

import SwiftUI

class EmojiArtDocument: ObservableObject {
    
    static let palette: String = "🍉⚾️🚚🐶🐻"
    
    // private as this VM will provide int -> CGFloat conversion for the
    @Published private var emojiArt: EmojiArt
    
    init() {
        emojiArt = EmojiArt()
        // testing:
        emojiArt.addEmoji("🐶", at: (-200,-100), size: 80)
        emojiArt.addEmoji("🐻", at: (50,100), size: 40)
    }
    
    // synctatic sugar convenience variables
    var emojis: [EmojiArt.Emoji] { emojiArt.emojis }
    var background: EmojiArt.Background { emojiArt.background }
    
    // MARK: -Intent(s)
    
    func setBackground(_ background: EmojiArt.Background) {
        emojiArt.background = background
        print("background set to \(background).")
    }
    
    func addEmoji(_ emoji: String, at location: (x:Int, y:Int), size: CGFloat) {
        emojiArt.addEmoji(emoji, at: location, size: Int(size))
    }
    
    // use index matching in order to be able to modify the model (ie can't change an emoji, but can change emojis[i]
    func moveEmoji(_ emoji: EmojiArt.Emoji, by offset: CGSize) {
        if let index = emojiArt.emojis.index(matching: emoji) {
            emojiArt.emojis[index].x += Int(offset.width)
            emojiArt.emojis[index].y += Int(offset.height)
        }
    }
        
    func scaleEmoji(_ emoji: EmojiArt.Emoji, by scale: CGFloat) {
        if let index = emojiArt.emojis.index(matching: emoji) {
            emojiArt.emojis[index].size = Int((CGFloat(emojiArt.emojis[index].size)*scale).rounded(.toNearestOrEven))
        }
    }
        
}
