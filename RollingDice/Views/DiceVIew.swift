
import SwiftUI


struct DiceView: View {
    @StateObject var viewModel: MotionViewModel = MotionViewModel()

     
//    private var tiledbackground: Color{
//        isTilted ? .mint : .white
//    }
    
    
    @State private var startClicked: Bool = false
    
    var body: some View {
        ZStack{
//           tiledbackground
//                .ignoresSafeArea()

            
            VStack(spacing:30){
                Text("Dice Roller").font(.title)
                VStack{
                    Text(startClicked ? "Shake to roll dice!!": "Click Start to begin session!")
                        .foregroundStyle(startClicked ? .purple: .brown)
                        .phaseAnimator([true, false]) { view, blinkPhase in
                            view.opacity(blinkPhase ? 1.0 : 0.0)
                        } animation: { _ in
                            .easeInOut(duration: 0.9)
                        }
//
//                    Text("Accelerometer")
//                    Text("X: \(viewModel.accelX)")
//                    Text("y: \(viewModel.accelY)")
//                    Text("z: \(viewModel.accelZ)")
                }
             
                
                
                VStack{
                    Image(systemName: "die.face.\(viewModel.diceNum).fill")
                        .font(.system(size: 150))
                        .rotation3DEffect(.degrees(viewModel.isRolling ? 720: 0),axis:(x:1, y:1, z:0))
                        .animation(.easeInOut(duration:1.0), value:viewModel.isRolling)
                }
            
                Text("Result: \(viewModel.diceNum)")
                        .animation(.easeIn(duration: 0.5), value: viewModel.isRolling)
                
                HStack(spacing:12){
                    
                    Button(
                        action:{
                            viewModel.start()
                            startClicked = true
                        },
                        label:{
                            Text("Start")
                                .frame(maxWidth:.infinity)
                        }
                        
                    )
                    .padding()
                    .foregroundStyle(Color.white)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.purple.opacity(0.6))
                            .shadow(color: .gray, radius: 2, x: 0, y: 2)
                    )
                    Button(
                        action:{
                            viewModel.stop()
                            startClicked = false

                        },
                        label:{
                            Text("Stop")
                                .frame(maxWidth:.infinity)
                        }
                        
                    )
                    .padding()
                    .foregroundStyle(Color.white)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.gray.opacity(0.8))
                            .shadow(color: .black, radius: 2, x: 0, y: 2)
                    )
                    
                    
                    
                }//end: HStack
                .padding()
                
//                Text(viewModel.almostLeveled())
//                    .font(.system(size: 20)).bold()
//                
                
//                VStack{
//                    Text("Gyroscope")
//                    Text("X: \(viewModel.gyroX)")
//                    Text("y: \(viewModel.gyroY)")
//                    Text("z: \(viewModel.gyroZ)")
//                }
            }
        }
        .onDisappear{
            viewModel.stop()
        }
    }

}

#Preview {
    DiceView()
}
