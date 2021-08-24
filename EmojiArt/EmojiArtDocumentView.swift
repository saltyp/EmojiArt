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
        VStack {
            ScrollView(.horizontal) {
                HStack {
                    ForEach(EmojiArtDocument.palette.map { String($0) }, id: \.self) {emoji in
                        Text(emoji)
                        .font(Font.system(size: self.defaultEmojiSize))
                    }
                }
            }
            .padding(.horizontal)
            Rectangle().foregroundColor(.yellow)
                .edgesIgnoringSafeArea([.horizontal, .bottom])
                .onDrop(of: ["public.image"], isTargeted: nil) { (providers,location) in
                    return self.drop(providers:providers)
                }
        }
        
    }
    
    private func drop(providers:[NSItemProvider]) -> Bool {
        let found = providers.loadFirstObject(ofType: URL.self) {url in
            print("dropped \(url)")
            self.document.setBackgroundURL(url)
        }
        if found {
            return true
        }
        return false
    }
    
    private let defaultEmojiSize: CGFloat = 40
    
}

//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView()
//    }
//}
