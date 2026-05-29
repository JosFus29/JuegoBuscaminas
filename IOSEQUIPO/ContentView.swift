//
//  ContentView.swift
//  IOSEQUIPO
//
//  Created by Alumno on 11/03/26.
//

import SwiftUI

struct ContentView: View {

    let filas = 5
    let columnas = 5
    

    let minas = [ (fila: 2,col:2), (fila: 2, col: 3), (fila: 4,col: 1)]
    @State var revelado: [[Bool]] = Array(
        repeating: Array(repeating: false, count: 5),
        count: 5
    )

    var body: some View {
        VStack {
            Text("Buscaminas")
                .font(.largeTitle)

            ForEach(0..<filas, id: \.self) { f in
                HStack {
                    ForEach(0..<columnas, id: \.self) { c in
                        
                        Button {
                            revelado[f][c] = true
                        } label: {
                            
                            ZStack {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 60, height: 60)
                                
                                if revelado[f][c] {
                                    
                                    if minas.contains(where: { $0.fila == f && $0.col  == c }) {
                                        Image("mina")
                                            .resizable()
                                            .scaledToFit()
                                            .padding(8)
                                    } else {
                                        Text("1")
                                            .foregroundColor(.green)
                                            .font(.title)
                                    }
                                
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
