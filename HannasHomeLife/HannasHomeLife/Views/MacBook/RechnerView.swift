//
//  RechnerView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import SwiftUI

struct RechnerView: View {
    
    @StateObject private var taschenRechnerViewModel = TaschenRechnerViewModel()
    
    @State private var now = Date()
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    
    
    var body: some View {
        NavigationStack {
            VStack {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    ZStack {
                        Image("macBook")
                            .resizable()
                        
                        ZStack(alignment: .top) {
                            Rectangle()
                                .foregroundStyle(.white)
                                .frame(width: 364, height: 320)
                            
                            VStack {
                                Text("Taschenrechner")
                                    .font(.headline)
                                    .padding()
                                
                                HStack {
                                    TextField("Startzahl", text: $taschenRechnerViewModel.ersteZahl)
                                        .textFieldStyle(.roundedBorder)
                                        .padding(.horizontal, 4)
                                    
                                    Button("Rechenschritt +") {
                                        taschenRechnerViewModel.rechnungHinuzfugen()
                                    }
                                    .buttonStyle(.bordered)
                                }
                                
                                
                                ScrollView {
                                    VStack {
                                        ForEach($taschenRechnerViewModel.zahlenOperatoren) { $zahlOperator in
                                            HStack {
                                                TextField("+,-,*,/", text: $zahlOperator.operatorSymbol)
                                                    .frame(width: 60)
                                                    .padding(.horizontal, 4)
                                                    .textFieldStyle(.roundedBorder)
                                                
                                                TextField("Zahl", text: $zahlOperator.zahl)
                                                    .textFieldStyle(.roundedBorder)
                                                
                                                Button {
                                                    if let idx = taschenRechnerViewModel.zahlenOperatoren
                                                        .firstIndex(where: {
                                                            $0.id == zahlOperator.id
                                                        }) {
                                                        taschenRechnerViewModel.zahlenOperatoren.remove(at: idx)
                                                    }
                                                } label: {
                                                    Image(systemName: "trash")
                                                }
                                                .buttonStyle(.borderless)
                                            }
                                        }
                                    }
                                }
                                
                                HStack {
                                    Button("Berechnen") {
                                        taschenRechnerViewModel.berechneErgebnis()
                                    }
                                    .buttonStyle(.borderedProminent)
                                    
                                    Text("Ergebnis: \(taschenRechnerViewModel.ergebnis)")
                                        .font(.subheadline)
                                }
                                
                                .padding(.bottom, 4)
                            }
                            .frame(width: 364, height: 320, alignment: .top)
                        }
                        .position(x: 200, y: 410)
                        
                        Rectangle()
                            .foregroundStyle(.gray)
                            .frame(width: 364, height: 20)
                            .position(x: 200, y: 250)
                        
                        Image(systemName: "wifi")
                            .position(x: 40, y: 250)
                        Image(systemName: "speaker.wave.3.fill")
                            .position(x: 80, y: 250)
                        Image(systemName: "battery.50")
                            .position(x: 120, y: 250)
                        Image(systemName: "network")
                            .position(x: 160, y: 250)
                        Image(systemName: "magnifyingglass")
                            .position(x: 200, y: 250)
                        
                        Text(dateString)
                            .position(x: 320, y: 250)
                        
                        Rectangle()
                            .frame(width: 500, height: 80)
                            .position(x: 200, y: 780)
                        
                        Rectangle()
                            .frame(width: 500, height: 80)
                            .position(x: 200, y: 10)
                    }
                    .frame(width: 400, height: 800)
                }
            }
        }
        .onReceive(timer) { now = $0 }
    }
}

#Preview {
    RechnerView()
}
