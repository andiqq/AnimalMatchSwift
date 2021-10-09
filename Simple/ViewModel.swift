//
//  model.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
// 

import Foundation

class ViewModel: ObservableObject {
    
    @Published var timeText = "0.0"
    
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
        var emoji: String
        var id: Int
    }
    
    func NewGame() {
        matchesFound = 0
        animalEmojis.shuffle()
        for i in animalEmojis.indices {
            animalEmojis[i].isVisible = true
        }
    }
    
    init() {
        for i in animals.indices {
            animalEmojis.append(Animal(emoji: animals[i], id: i))
        }
        NewGame()
    }
    
    func animalTapped(animal: Animal) {
        let chosenIndex = index(of: animal)
        
        if !on {
            on = true
            stopWatch()
        }
        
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
            if matchesFound == 8 {
                on = false
                stopWatch()
                timeText += " - new game ?"
                count = 0
                NewGame()
            }
            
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
    
    var count = 0.0
    var on = false
    var newGameString = ""
    
    func stopWatch() {
        DispatchQueue.global().async { [self] in
            while self.on {
                DispatchQueue.main.async {
                    timeText = (String(format: "%.1f", count ))
                }
                count += 0.1
                usleep(100000)
            }
        }
    }
}
