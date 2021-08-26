//
//  EmojiArtDocumentView.swift
//  EmojiArt
//
//  Created by TrishDan on 8/22/21.
//

import SwiftUI

struct EmojiArtDocumentView: View {
    @ObservedObject var document : EmojiArtDocument
    
    var body: some View {
        VStack(spacing: 0) {
            documentBody
            palette
        }
    }
        
    var documentBody: some View {
        GeometryReader { geometry in
            ZStack {
                Rectangle().foregroundColor(.yellow)
                    .edgesIgnoringSafeArea([.horizontal, .bottom])
//                    .onDrop(of: ["public.image"], isTargeted: nil) { (providers,location) in
//                        drop(providers:providers, at) }
                ForEach(document.emojis) { emoji in
                    Text(emoji.text)
                        .font(.system(size: fontSize(for:emoji)))
                        .position(position(for:emoji, in: geometry))
                }
            }
            .onDrop(of: [.plainText, .url, .image], isTargeted: nil) { providers, location in
                drop(providers: providers, at: location, in: geometry)
            }
        }
    }
    
    //MARK: - Drag and Drop
    
    private func drop(providers: [NSItemProvider], at location: CGPoint, in geometry: GeometryProxy) -> Bool {
        var found = providers.loadObjects(ofType: URL.self) { url in
            document.setBackground(EmojiArt.Background.url(url.imageURL))
        }
        if !found {
            found = providers.loadObjects(ofType: UIImage.self) { image in
                if let data = image.jpegData(compressionQuality: 1.0) {
                    document.setBackground(.imageData(data))
                }
            }
        }
        if !found {
            found =  providers.loadObjects(ofType: String.self) { string in
                if let emoji = string.first, emoji.isEmoji {
                    document.addEmoji(
                        String(emoji),
                        at: convertToEmojiCoordinates(location, in: geometry),
                        size: defaultEmojiSize
                    )
                }
            }
        }
        return found
    }
    
    //MARK: - Positioning/Sizing Emoji
    
    private func position(for emoji: EmojiArt.Emoji, in geometry: GeometryProxy) -> CGPoint {
        convertFromEmojiCoordinates((emoji.x, emoji.y), in: geometry)
    }
    
    // TD: to be expanded with functionality to change scale
    private func fontSize(for emoji: EmojiArt.Emoji) -> CGFloat {
        CGFloat(emoji.size)
    }
    
    private func convertToEmojiCoordinates(_ location: CGPoint, in geometry: GeometryProxy) -> (x: Int, y: Int) {
        // remove center as EmojiCoordinates is wrt center
        let center = geometry.frame(in: .local).center
        return (
            x: Int(location.x - center.x),
            y: Int(location.y - center.y)
        )
    }
    
    private func convertFromEmojiCoordinates(_ location: (x: Int, y: Int), in geometry: GeometryProxy) -> CGPoint {
        // use GeometryProxy from GeometryReader to figure out what the center is:
        let center = geometry.frame(in: .local).center
        return CGPoint(
            x: center.x + CGFloat(location.x),
            y: center.y + CGFloat(location.y)
        )
    }
    
    //MARK: - Zooming
    
    //MARK: - Palette
    
    var palette: some View {
        ScrollingEmojisView(emojis: testEmojis)
            .font(Font.system(size: self.defaultEmojiSize))
    }
     
    private let defaultEmojiSize: CGFloat = 40
    
    let testEmojis = "🐶🐱🐭🐹🐰🦊🍏🍎🍐🚛🚜"

}
    

struct ScrollingEmojisView: View {
    let emojis: String
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack {
                // map can be applied to Strings, and id needed as Strings aren't identifiable
                ForEach(emojis.map { String($0) }, id: \.self) {emoji in
                    Text(emoji)
                        .onDrag {NSItemProvider(object: emoji as NSString)}
                }
            }
        }
    }
}
    
    
    

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        EmojiArtDocumentView(document: EmojiArtDocument())
    }
}
