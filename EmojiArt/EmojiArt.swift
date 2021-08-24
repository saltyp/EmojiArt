//
//  EmojiArt.swift
//  EmojiArt
//
//  Created by TrishDan on 8/22/21.
//

import Foundation

struct EmojiArt {
    var background: Background = Background.blank
    var emojis = [Emoji]()
    
    struct Emoji: Identifiable, Hashable {
        let text: String // once made, an emoji text can't change
        var x: Int
        var y: Int
        var size: Int
        let id: Int //for Identifiable protocol, UUID is overkill
        
        // create private init to protect ag outside creation of emojis (outside of this _file_, not struct)
        fileprivate init(text: String, x: Int, y: Int, size: Int, id: Int) {
            self.text = text
            self.x = x
            self.y = y
            self.size = size
            self.id = id
        }
    }
    
    init() { } // empty init to indicate can't init an Emoji via EmojiArt
    
    private var uniqueEmojiId = 0
    
    mutating func addEmoji(_ text: String, at location: (x: Int, y:Int), size: Int) {
        self.uniqueEmojiId += 1
        emojis.append(Emoji(text: text, x: location.x, y: location.y, size: size, id: self.uniqueEmojiId))
    }
    
  
    
}
