//
//  MotionViewModel.swift
//  RollingDice
//
//  Created by Kit Sitou on 6/17/26.
//

import Foundation
import Combine

class MotionViewModel: ObservableObject {
    @Published var accelX: Double = 0.0
    @Published var accelY: Double = 0.0
    @Published var accelZ: Double = 0.0

    @Published var gyroX: Double = 0.0
    @Published var gyroY: Double = 0.0
    @Published var gyroZ: Double = 0.0

    @Published var isRunning: Bool = false
    
    @Published var diceNum: Int = 1
    @Published var isRolling: Bool = false
    @Published var shake: Double = 0.0
    
    @Published var wasShaken: Bool = false
    var motion: MotionService = MotionService()
    
    func start(){
        if isRunning == true{return}
        
        motion.startGettingValues(onAccel: {(x:Double,y:Double,z:Double) in
            
            self.accelX = x
            self.accelY = y
            self.accelZ = z
            
            let magnitude = sqrt(x*x+y*y+z*z)
            self.shake = magnitude
            self.rollDice(magnitude: magnitude)

            
        }, onGyro: {(x:Double, y:Double, z:Double) in
            self.gyroX = x
            self.gyroY = y
            self.gyroZ = z
            
            
        })
        rollDice()

    }
    func stop(){
        motion.stop()
        isRunning = false
    }
    
    func almostLeveled() -> String{
        let xAbs = abs(accelX)
        let yAbs = abs(accelY)
        
        if xAbs < 0.10 && yAbs < 0.10{
            return "Your phone is leveled \(xAbs), \(yAbs)"
        }else {
            return "Your phone is tiled!"
        }
    }
    
    func rollDice(magnitude: Double = 0.0){
        
        if magnitude > 2.0 && wasShaken == false{
            wasShaken = true
            isRolling = true
         
        }
        if magnitude < 1.3 && wasShaken{
            wasShaken = false
            diceNum = Int.random(in: 1...6)
            isRolling = false
         
        }
    }
    
}


