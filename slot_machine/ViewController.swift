//
//  ViewController.swift
//  slot_machine
//
//  Created by Getepay 2022 on 16/02/25.
//

//import UIKit
//import SwiftUI
//
////class ViewController: UIViewController {
////
////    override func viewDidLoad() {
////        super.viewDidLoad()
////        // Do any additional setup after loading the view.
////    }
///
/// own code ..
//struct Hexagon: Shape {
//    func path(in rect: CGRect) -> Path {
//        return Path {path in
//            
//            let p1 = CGPoint(x: 0, y: 20)
//            let p2 = CGPoint(x: 0, y: rect.height - 20)
//            let p3 = CGPoint(x: rect.width/2, y: rect.height)
//            let p4 = CGPoint(x: rect.width, y: rect.height - 20)
//            let p5 = CGPoint(x: rect.width, y: 20)
//            let p6 = CGPoint(x: rect.width/2, y: 0)
//            
//            path .move(to: p6)
//            
//            path.addArc(tangent1End: p1, tangent2End: p2, radius: 15)
//            path.addArc(tangent1End: p2, tangent2End: p3, radius: 15)
//            path.addArc(tangent1End: p3, tangent2End: p4, radius: 15)
//            path.addArc(tangent1End: p4, tangent2End: p5, radius: 15)
//            path.addArc(tangent1End: p5, tangent2End: p6, radius: 15)
//            path.addArc(tangent1End: p6, tangent2End: p1, radius: 15)
//            
//        }
//    }
//    
//}
//
//enum Choice : Int, Identifiable {
//    
//    var id : Int {
//        rawValue
//    }
//    case success, failure
//}
//
//    struct ContentView : View {
//        
//        @State public var symbols = ["fees_web", "logout_vector" , "students_web" , "login_back_image"]
//        @State public var numbers = [0,1,2,3]
//        @State public var counter = 0
//        @State public var showingAlert : Choice?
//        
//        
//        var body: some View {
//            
//            ZStack{
////                Image("fees_web").resizable().ignoresSafeArea(.all)
//                
//                VStack (alignment: .center, spacing: 80){
//                    
//                    HStack{
//                        Image("login_back_image").resizable().scaledToFit().shadow(color: .orange, radius:1,y: 3)
//                        
//                        Text("Slot Machine").font(.system(size: 30)).fontWeight(.black).shadow(color: .orange, radius:1,y: 3)
//                        
//                        Image("logout_vector").resizable().scaledToFit().shadow(color: .orange, radius:1,y: 3)
//                        
//                        //logout_vector , students_web
//                    }.frame(width: .infinity,height: 50,alignment: .center)
//                    
//                    VStack (spacing: 15) {
//                        
//                        HStack (spacing : 35) {
//                            Hexagon().fill(Color.white.opacity(0.5)).frame(width: 100,height: 120,alignment: .center).overlay(Image(symbols[numbers[0]]).resizable().scaledToFit().frame(width: 80,height: 70,alignment: .center).shadow(color: .gray,radius: 4,x: 4,y: 5))
//                            
//                            Hexagon().fill(Color.white.opacity(0.5)).frame(width: 100,height: 120,alignment: .center).overlay(Image(symbols[numbers[1]]).resizable().scaledToFit().frame(width: 80,height: 70,alignment: .center).shadow(color: .gray,radius: 4,x: 4,y: 5))
//                            
//                        }
//                        Hexagon().fill(Color.white.opacity(0.5)).frame(width: 100,height: 120,alignment: .center).overlay(Image(symbols[numbers[2]]).resizable().scaledToFit().frame(width: 80,height: 70,alignment: .center).shadow(color: .gray,radius: 4,x: 4,y: 5))
//                       
//                            HStack (spacing : 35) {
//                                Hexagon().fill(Color.white.opacity(0.5)).frame(width: 100,height: 120,alignment: .center).overlay(Image(symbols[numbers[0]]).resizable().scaledToFit().frame(width: 80,height: 70,alignment: .center).shadow(color: .gray,radius: 4,x: 4,y: 5))
//                                
//                                Hexagon().fill(Color.white.opacity(0.5)).frame(width: 100,height: 120,alignment: .center).overlay(Image(symbols[numbers[1]]).resizable().scaledToFit().frame(width: 80,height: 70,alignment: .center).shadow(color: .gray,radius: 4,x: 4,y: 5))
//                                
//                            }
//                    }
//                    
//                    Button {
//                        self.numbers[0] = Int.random(in: 0...self.symbols.count - 1)
//                        self.numbers[1] = Int.random(in: 0...self.symbols.count - 1)
//                        self.numbers[2] = Int.random(in: 0...self.symbols.count - 1)
//                        
//                        counter += 1
//                        
//                        // success case
//                        if self.numbers[0] == self.numbers[1] && self.numbers[1] == self.numbers[2] {
//                            self.showingAlert = .success
//                            counter = 0
//                            
//                        }
//                        // failure  case
//                        
//                        if counter > 5 {
//                            self.showingAlert = .failure
//                            counter = 0
//                            
//                        }
//                        print("hello")
//                    }
//                    label: {
//                        RoundedRectangle(cornerRadius: 10).fill(Color("color")).overlay(Text("Spin").fontWeight(.black).font(.title3)).foregroundColor(.black).frame(width: 200,height: 40,alignment: .center).shadow(color: .gray, radius: 1,y: 4)
//                    }
//                }
//                
//                .alert(item: $showingAlert) {
//                    alert -> Alert in
//                    switch alert {
//                        
//                    case .success :
//                        
//                        return Alert (title: Text("Yahh ! you won"),message: Text("Born with the charm"),dismissButton: .cancel())
//                    
//                    case .failure :
//                        
//                        return Alert (title: Text("Oopsss!!"),message: Text("Better luck next time"),dismissButton: .cancel())
//                    }
//                }
//                    
//                    
//                
//            }
//        }
//    }
//}

// chat gpt code of game

import SwiftUI

struct ContentView: View {
    
    @State private var symbols = ["fees_web", "logout_vector", "students_web", "login_back_image"]
    @State private var numbers = [0,1,2,3]
    @State private var counter = 0
    @State private var showingAlert: Choice?
    @State private var remainingTime = 30  // Countdown time
    @State private var isTimerExpired = false // Tracks if the timer expired
    @State private var timer: Timer? = nil
    
    var body: some View {
        ZStack {
            VStack(alignment: .center, spacing: 30) {
                
                // Timer Display
                Text("Remaining Time: \(remainingTime) sec")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(isTimerExpired ? .red : .green)

                VStack(spacing: 15) {
                    HStack(spacing: 35) {
                        slotView(index: 0)
                        slotView(index: 1)
                    }
                    slotView(index: 2)
                    HStack(spacing: 35) {
                        slotView(index: 0)
                        slotView(index: 1)
                    }
                }

                // Spin Button (Disabled if Timer Expired)
                Button {
                    if isTimerExpired {
                        showingAlert = .failure
                    } else {
                        spin()
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color("color"))
                        .overlay(Text("Spin").fontWeight(.black).font(.title3))
                        .foregroundColor(.black)
                        .frame(width: 200, height: 40, alignment: .center)
                        .shadow(color: .gray, radius: 1, y: 4)
                }
                .disabled(isTimerExpired) // Disables spin if timer expired

                // Restart Button (Only Shows if Timer Expired)
                if isTimerExpired {
                    Button {
                        restartGame()
                    } label: {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.red)
                            .overlay(Text("Restart Game").fontWeight(.black).font(.title3).foregroundColor(.white))
                            .frame(width: 200, height: 40, alignment: .center)
                            .shadow(color: .gray, radius: 1, y: 4)
                    }
                }
            }
            .onAppear {
                startTimer() // Start the countdown timer when the view appears
            }
            .alert(item: $showingAlert) { alert -> Alert in
                switch alert {
                case .success:
                    return Alert(title: Text("Yahh! You won"), message: Text("Born with the charm"), dismissButton: .cancel())
                case .failure:
                    return Alert(title: Text("Oops!"), message: Text(isTimerExpired ? "Time expired! Restarting game." : "Better luck next time"), dismissButton: .cancel())
                }
            }
        }
    }
    
    func spin() {
        self.numbers[0] = Int.random(in: 0..<symbols.count)
        self.numbers[1] = Int.random(in: 0..<symbols.count)
        self.numbers[2] = Int.random(in: 0..<symbols.count)

        counter += 1
        
        if numbers[0] == numbers[1] && numbers[1] == numbers[2] {
            showingAlert = .success
            counter = 0
        } else if counter >= 5 {
            showingAlert = .failure
            counter = 0
        }
    }
    
    func startTimer() {
        isTimerExpired = false
        remainingTime = 10
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if remainingTime > 0 {
                remainingTime -= 1
            } else {
                isTimerExpired = true
                timer?.invalidate() // Stop the timer
            }
        }
    }
    
    func restartGame() {
        counter = 0
        startTimer() // Restart the timer
    }
    
    func slotView(index: Int) -> some View {
        Hexagon()
            .fill(Color.white.opacity(0.5))
            .frame(width: 100, height: 120, alignment: .center)
            .overlay(
                Image(symbols[numbers[index]])
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 70, alignment: .center)
                    .shadow(color: .gray, radius: 4, x: 4, y: 5)
            )
    }
}

enum Choice: Int, Identifiable {
    var id: Int { rawValue }
    case success, failure
}

struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        return Path { path in
            let p1 = CGPoint(x: 0, y: 20)
            let p2 = CGPoint(x: 0, y: rect.height - 20)
            let p3 = CGPoint(x: rect.width / 2, y: rect.height)
            let p4 = CGPoint(x: rect.width, y: rect.height - 20)
            let p5 = CGPoint(x: rect.width, y: 20)
            let p6 = CGPoint(x: rect.width / 2, y: 0)
            
            path.move(to: p6)
            path.addArc(tangent1End: p1, tangent2End: p2, radius: 15)
            path.addArc(tangent1End: p2, tangent2End: p3, radius: 15)
            path.addArc(tangent1End: p3, tangent2End: p4, radius: 15)
            path.addArc(tangent1End: p4, tangent2End: p5, radius: 15)
            path.addArc(tangent1End: p5, tangent2End: p6, radius: 15)
            path.addArc(tangent1End: p6, tangent2End: p1, radius: 15)
        }
    }
}

#Preview {
    ContentView()
//    Hexagonal().frame(width: 100,height: 100,alignment: .center)
}
