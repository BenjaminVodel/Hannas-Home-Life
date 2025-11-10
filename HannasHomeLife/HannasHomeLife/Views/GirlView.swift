//
//  GirlView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI
import SwiftData

struct GirlView: View {
    @Environment(\.modelContext) var context
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    @EnvironmentObject var questionViewModel: QuestionViewModel
    @EnvironmentObject var happysViewModel: HappysViewModel
    
    @State private var quizActive = false
    @State private var currentQuestion: QuestionModel?
    @State private var showRewardMessage = false
    @State private var rewardLabel = ""
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .center, spacing: 4) {
                Text("HappyPoints: \(happysViewModel.happyPoints)")
                    .foregroundStyle(.yellow)
                
                Text(quizActive ? (currentQuestion?.question ?? "") :
                        "Hey, möchtest du mit mir ein paar Coding-Aufgaben machen? Wenn du sie richtig lösen kannst bekommst du Happy-Points von mir.")
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
                .font(.system(size: 20))
                .padding(.top, 10)
                
                Button(quizActive ? "Quiz beenden" : "Quiz starten") {
                    if quizActive {
                        quizActive = false
                        currentQuestion = nil
                        questionViewModel.selectedAnswer = nil
                    } else {
                        questionViewModel.loadQuestions()
                        currentQuestion = questionViewModel.questions.randomElement()
                        questionViewModel.selectedAnswer = nil
                        quizActive = true
                    }
                }
                .font(.system(size: 30))
                
                if showRewardMessage {
                    Text(rewardLabel)
                        .font(.system(size: 24))
                        .foregroundStyle(.green)
                        .padding(.top, 10)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            
            ZStack {
                Image(outfitViewModel.selectedBody.image)
                    .resizable()
                Image("head")
                    .resizable()
                Image(outfitViewModel.selectedGlasses.image)
                    .resizable()
                Image(outfitViewModel.selectedHair.image)
                    .resizable()
                Image(animationViewModel.eyesOpen ? "eyesOpen" : "eyesClosed")
                    .resizable()
                Image(animationViewModel.mouthOpen ? "mouthOpen" : "mouthClosed")
                    .resizable()
                Image(outfitViewModel.selectedNecklace.image)
                    .resizable()
                Image(outfitViewModel.selectedBeanie.image)
                    .resizable()
            }
            .scaledToFit()
            .frame(width: 260)
            .position(x: 200, y: 520)
            
            if let question = currentQuestion, quizActive {
                
                VStack(spacing: 10) {
                    ForEach(Array(question.answers.enumerated()), id: \.offset) { index, answer in
                        Button {
                            questionViewModel.selectedAnswer = index
                            let correct = questionViewModel.checkAnswer(for: question)
                            rewardLabel = correct ? "+5" : "+0"
                            if correct { happysViewModel.happyPoints += 5 }
                            showRewardMessage = true
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                showRewardMessage = false
                                questionViewModel.selectedAnswer = nil
                                currentQuestion = questionViewModel.questions.randomElement()
                            }
                        } label: {
                            Text(answer)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(10)
                                .foregroundStyle(.black)
                        }
                        
                    }
                    .frame(width: 250)
                }
                
                .position(x: 200, y: 540)
            }
        }
        .onAppear {
            animationViewModel.startBlinking()
            animationViewModel.startTalking()
        }
        .onDisappear {
            animationViewModel.stopBlinking()
            animationViewModel.stopTalking()
        }
    }
}

#Preview {
    GirlView()
        .environmentObject(AnimationViewModel())
        .environmentObject(OutfitViewModel())
        .environmentObject(QuestionViewModel())
        .environmentObject(HappysViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
