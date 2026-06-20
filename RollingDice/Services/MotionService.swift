//
//  MotionService.swift
//  RollingDice
//
//  Created by Kit Sitou on 6/17/26.
//


import CoreMotion
import Foundation

class MotionService{
    private let motionManager: CMMotionManager = CMMotionManager()
    
    func startGettingValues(
        onAccel:@escaping (Double, Double, Double) -> Void,
        onGyro:@escaping (Double, Double, Double) -> Void
        
    ){
        if self.motionManager.isAccelerometerAvailable{
            self.motionManager.accelerometerUpdateInterval = 0.1
            
            let accelerationHandler: (CMAccelerometerData? , Error?) -> Void = { data, error in
                
                if let safeData = data {
                    let x:Double = safeData.acceleration.x
                    let y:Double = safeData.acceleration.y
                    let z:Double = safeData.acceleration.z
                    
                    onAccel(x, y, z)
                }
            }
            self.motionManager.startAccelerometerUpdates(to: .main, withHandler: accelerationHandler)
            
        }
        if self.motionManager.isGyroAvailable == true {
            self.motionManager.accelerometerUpdateInterval = 0.1
            
            self.motionManager.startGyroUpdates(to: .main) { (data,error) in
                if let safeData = data {
                    let x:Double = safeData.rotationRate.x
                    let y:Double = safeData.rotationRate.y
                    let z:Double = safeData.rotationRate.z
                    
                    onGyro(x, y, z)
                }
                
            }
            
            
        }
        
    }
    
    func stop(){
        self.motionManager.stopGyroUpdates()
        self.motionManager.stopAccelerometerUpdates()
    }
}
