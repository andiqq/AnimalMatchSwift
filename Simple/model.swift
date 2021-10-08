//
//  model.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
//

import Foundation

struct model {
    
    var timeString = ""
    
    let animals = ["🦓","🦓",
                   "🦔","🦔",
                   "🦘","🦘",
                   "🦒","🦒",
                   "🐿","🐿",
                   "🦢","🦢",
                   "🐄","🐄",
                   "🐘","🐘"]
    
    var matchesFound = 0
    var findingMatch = false
    var lastAnimal: Animal?
    
    var animalEmojis: [Animal] = []
    
    struct Animal: Identifiable {
        var isVisible = true
        var isMatched = false
        var emoji: String
        var id: Int
    }
    
    mutating func NewGame() {
        matchesFound = 0
        animalEmojis.shuffle()
        for i in animalEmojis.indices {
            animalEmojis[i].isVisible = true
        }
        print (animalEmojis)
    }
    
    init() {
        for i in animals.indices {
            animalEmojis.append(Animal(emoji: animals[i], id: i))
        }
        
        NewGame()
    }
    
    mutating func animalTapped(animal: Animal) {
        let chosenIndex = index(of: animal)
        
        // if there is not a first card chosen
        if !findingMatch {
            animalEmojis[chosenIndex].isVisible = false
            lastAnimal = animal
            findingMatch = true
            
        // if there is the first card chosen and the second card matches
        } else if animal.emoji == lastAnimal!.emoji {
            matchesFound += 1
            animalEmojis[chosenIndex].isVisible = false;
            findingMatch = false
            
        // if there is the first card chosen and the second card does not match
        } else {
            animalEmojis[index(of: lastAnimal!)].isVisible = true
            findingMatch = false
        }
    }
    
    func index(of animal: Animal) -> Int {
        for index in 0..<animalEmojis.count {
            if animalEmojis[index].id == animal.id {
                return index
            }
        }
        return 0
    }
}
