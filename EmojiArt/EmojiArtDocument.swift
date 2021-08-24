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
    }
    
    // synctatic sugar convenience variables
    var emojis: [EmojiArt.Emoji] { emojiArt.emojis }
    var background: EmojiArt.Background { emojiArt.background }
    
    // MARK: -Intent(s)
    
    func addEmoji(_ emoji: String, at location: CGPoint, size: CGFloat) {
        emojiArt.addEmoji(emoji, at: (Int(location.x), Int(location.y)), size: Int(size))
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
    
    func setBackgroundURL(_ url: URL?) {
        emojiArt.background = EmojiArt.Background.url(url!)
    }
    
}
