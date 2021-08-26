//
//  EmojiArtModelBackground.swift
//  EmojiArt
//
//  Created by TrishDan on 8/23/21.
//

import Foundation

extension EmojiArt {
    
    enum Background : Equatable {
        case blank
        case url(URL)
        case imageData(Data)
    
        var url: URL? {
            switch self {
                case .url(let url): return url // let url names the associated data URL url.
                default: return nil
            }
        }
        
        var imageData: Data? {
            switch self {
                case .imageData(let data): return data
                default: return nil
            }
        }
    }
    
}

