//
//  ViewController.swift
//  MoodTrackerApp
//
//  Created by Lia Manning on 1/31/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var moodLabel: UILabel!
    @IBOutlet weak var moodSlider: UISlider!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var savedMood: UILabel!
    
    @IBAction func sliderMoved(_ sender: UISlider) {
        updateMoodLabel(for: sender.value)
    }
    
    func updateMoodLabel(for value: Float){
        let mood: String
        
        switch value {
        case 0...20:
            mood = "Very Sad 😢"
        case 21...40:
            mood = "Sad 🙁"
        case 41...60:
            mood = "Neutral 😐"
        case 61...80:
            mood = "Happy 🙂"
        case 81...100:
            mood = "Very Happy 😄"
        default:
            mood = " "
        }
        
        moodLabel.text = "Feeling: \(mood)"
    }
    
    @IBAction func saveMood(_ sender: Any) {
        let date = datePicker.date
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        
        let dateString = formatter.string(from: date)
        let emoji = currentMoodEmoji(from: moodSlider.value)
        
        savedMood.text = "On \(dateString), you felt \(emoji)"
        savedMood.isHidden = false
    }
    
    func currentMoodEmoji(from value: Float) -> String {
        switch value {
            case 0...20:
                return "😢"
            case 21...40:
                return "🙁"
            case 41...60:
                return "😐"
            case 61...80:
                return "🙂"
            case 81...100:
                return "😄"
            default:
                return " "
        }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateMoodLabel(for: moodSlider.value)
        // Do any additional setup after loading the view.
    }


}

