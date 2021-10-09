//
//  ContentView.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
//

import SwiftUI

struct ContentView: View {
    @StateObject var game = model()
    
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
                    animalView(animal: animal)
                        .onTapGesture {
                            game.animalTapped(animal: animal)
                        }
                }
            }
            Text( (String(format: "%.1f", game.count ) + game.newGameString) )
                .font(.title)
                .padding()
                .onTapGesture {
                    if game.matchesFound == 8 {
                        game.NewGame()
                    }
                }
        }
    }
}

struct animalView: View {
    let animal: model.Animal
    var body: some View {
        Text(animal.emoji)
            .font(Font.system(size: 64))
            .opacity(animal.isVisible ? 1 : 0)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let game = model()
        ContentView(game: game)
    }
}
