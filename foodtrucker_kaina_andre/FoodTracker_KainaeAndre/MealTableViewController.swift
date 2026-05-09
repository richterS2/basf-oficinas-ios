//
//  MealTableViewController.swift
//  FoodTracker_KainaeAndre
//
//  Created by Station_02 on 27/11/19.
//  Copyright © 2019 Station_02. All rights reserved.
//

import UIKit
import os.log
class MealTableViewController: UITableViewController {
    
    //MARK: Properties
    var meals = [Meal]()
    
    //Mark: Actions
    @IBAction func unwindToMealList(sender: UIStoryboardSegue) {
        if let sourceViewController = sender.source as? MealViewController, let meal = sourceViewController.meal {
        
            if let selectedIndexPath = tableView.indexPathForSelectedRow {
                // Update an existing meal .
               meals[selectedIndexPath.row] = meal
                tableView.reloadData()
                
            }
            else {
                // Add a new meal.
                let newIndexPath = IndexPath(row: meals.count, section: 0)
                
                meals . append ( meal )
                tableView . insertRows ( at : [ newIndexPath ], with : . automatic )
                
            }
        }
    }
    
    
    
    
    //MARK: Private Methods
    private func loadSampleMeals() {
        let photo1 = UIImage (named: "meal1")
        let photo2 = UIImage (named: "meal2")
        let photo3 = UIImage (named: "meal3")
        
        guard let meal1 = Meal(name: "Caprese  Salad",photo: photo1, rating: 4) else {
            fatalError("unable to initiate meal")
        }
            
        guard let meal2 = Meal(name: "Chicken and potatoes",photo: photo2, rating: 5) else {
            fatalError("unable to initiate meal")
        }
            
        guard let meal3 = Meal(name: "Pasta with meatballs",photo: photo3, rating: 3) else {
            fatalError("unable to initiate meal")
        }
        
        meals += [meal1, meal2, meal3]
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // load the sample data
        loadSampleMeals()
    }
    
    
    
    
    // MARK: - Table view data source
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meals.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellIdentifier = "MealTableViewCell"
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath) as?
        MealTableViewCell else {
            fatalError("The dequeued cell is not an instance of MealTableViewCell.")
            
        }
        // Fetches the appropriate meal for the data source layout.
        let meal = meals[indexPath.row]
        
        cell.nameLabel.text = meal.name
        cell.PhotoImageView.image = meal.photo
        cell.RatingControl.rating = meal.rating

        return cell
    }

    //MARK: - Navigation
    
    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare (for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        switch (segue.identifier ?? "") {
        case "AddItem":
        os_log("Adding a new meal.", log: OSLog.default, type: .debug)
            
        case "ShowDetail":
            guard let mealDetailViewController = segue.destination as?
            MealViewController else {
                fatalError("Unexpected destination: \(segue.destination)")
            }
            guard let selectedMealCell = sender as? MealTableViewCell else {
                fatalError("Unexpected destination: \(segue.destination)")
            }
            guard let indexPath = tableView.indexPath(for: selectedMealCell) else {
                fatalError("The selected cell is not being displayed by the table")
                
            }
            
            let selectedMeal = meals [indexPath.row]
            mealDetailViewController . meal = selectedMeal
            
            
        default:
            fatalError ("Unexpected Segue Identifier; \(String(describing:  segue . identifier )) " )
        }
        
    }
}
