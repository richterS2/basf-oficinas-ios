//
//  FoodTraker_Ana_Luiza_PedroTests.swift
//  FoodTraker_Ana Luiza PedroTests
//
//  Created by Station_04 on 18/11/19.
//  Copyright © 2019 Station_04. All rights reserved.
//

import XCTest
@testable import FoodTraker_Ana_Luiza_Pedro

class FoodTraker_Ana_Luiza_PedroTests: XCTestCase {

    //MARK: Meal Class tests
    
    // Confirm that the Meal initializer returns a Meal object when passed valid parameters.
    
    func testeMealInicializationSucceeds () {
        
    //Zero rating
        let zeroRatingMeal = Meal.init(name: "Zero", photo: nil,rating: 0)
        XCTAssertNotNil(zeroRatingMeal)
        
    // Highest positive rating
        let positiveRatingMeal = Meal.init(name: "Positive", photo: nil, rating: 5)
        XCTAssertNotNil(positiveRatingMeal)
    }
       
    func testMealInitializationFails () {
    
        // Negative rating
        let negativeRatingMeal = Meal.init(name: "Negative" , photo: nil , rating: -1)
        XCTAssertNil(negativeRatingMeal)
        
        // Empty String
        let emptyStringMeal = Meal.init(name: "" , photo: nil , rating: 0)
        XCTAssertNil(emptyStringMeal)

        // Rating exceeds maximum
        let largeRatingMeal = Meal.init(name: "Large" , photo: nil , rating: 6)
        XCTAssertNil(largeRatingMeal)
    
    
    
    }
}


    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
