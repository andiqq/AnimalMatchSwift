//
//  ContentView.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
//

import SwiftUI

struct GameView: View {
    @ObservedObject var game: ViewModel
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack {
            Text("Find all the matching animals")
                .font(.title2)
                .fontWeight(.medium)
                .padding()
            
            LazyVGrid(columns: columns, spacing: 50) {
                ForEach (game.animalEmojis) { animal in
                    Text(animal.emoji)
                        .font(Font.system(size: 64))
                        .opacity(animal.isVisible ? 1 : 0)
                        .onTapGesture {
                            game.animalTapped(animal: animal)
                        }
                }
            }
            
            Text( game.timeText )
                .font(.title)
                .padding()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let game = ViewModel()
        GameView(game: game)
    }
}
