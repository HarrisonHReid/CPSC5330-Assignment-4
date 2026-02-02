//
//  ViewController.swift
//  MoodTracker
//
//  Created by Britt.Reid on 2026-02-01.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var moodLabel: UILabel!
    @IBOutlet weak var moodSlider: UISlider!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var savedMoodLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        updateMoodLabel()
    }

    @IBAction func sliderValueChanged(_ sender: UISlider) {
        updateMoodLabel()
    }

    @IBAction func saveMoodTapped(_ sender: UIButton) {
        saveMoodEntry()
    }

    func updateMoodLabel() {
        let value = Int(moodSlider.value)
        moodLabel.text = moodDescription(for: value)
    }

    func moodDescription(for value: Int) -> String {
        switch value {
        case 0...20:
            return "Very Sad 😢"
        case 21...40:
            return "Sad 🙁"
        case 41...60:
            return "Neutral 😐"
        case 61...80:
            return "Happy 🙂"
        default:
            return "Very Happy 😄"
        }
    }

    func saveMoodEntry() {
        let moodText = moodDescription(for: Int(moodSlider.value))

        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        let dateString = formatter.string(from: datePicker.date)

        savedMoodLabel.text = "On \(dateString), you felt \(moodText)"
    }
}
