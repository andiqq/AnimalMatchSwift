//
//  ContentView.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var game: model
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack {
            Text("Find all the matching animals")
                .font(.title)
                .fontWeight(.medium)
                .padding()
            
            LazyVGrid(columns: columns, spacing: 50) {
                ForEach (game.animalEmojis) { animal in
                    animalView(animal: animal)
                        .onTapGesture {
                            game.animalTapped(animal: animal)
                            print(game.matchesFound)
                            if !game.on {
                                game.on = true
                                game.stopWatch()
                            }
                        }
                }
            }
            Text( (String(format: "%.1f", game.count ) + game.newGameString) )
                .font(.title)
                .padding()
                .onTapGesture {
                    if game.matchesFound == 8 {
                        game.NewGame()
                        game.count = 0
                        game.newGameString = ""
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
