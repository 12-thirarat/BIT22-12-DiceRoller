//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-12 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot = 1
    @State private var numberDota = 1
    @State private var numberLol = 1
    
    var body: some View {
        VStack{
            Text("ทอยเต๋า")
                .bold()
                .font(.system(size: 40))
        }
        .padding()
        HStack{
            VStack{
            
                Image(systemName: "die.face.\(numberDot)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDot = Int.random(in: 1...6)
                    }
                    
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            VStack{
                Image(systemName: "die.face.\(numberDota)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberDota = Int.random(in: 1...6)
                    }
                    
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            VStack{
                Image(systemName: "die.face.\(numberLol)")
                    .font(.system(size: 100))
                
                Button(action:{
                    
                    withAnimation{
                        numberLol = Int.random(in: 1...6)
                    }
                    
                    
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
        }
        
        Text("\(numberDot+numberDota+numberLol)")
            .font(.system(size: 70))
        
        Button(action:{
            numberDot = 1
            numberDota = 1
            numberLol = 1
        },label:{
            Text("Reset")
                .underline()
        })
    }
}

#Preview {
    ContentView()
}
