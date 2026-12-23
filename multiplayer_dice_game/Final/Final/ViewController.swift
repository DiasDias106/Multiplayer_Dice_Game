import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var txtPlayers: UITextField!
    
    @IBOutlet weak var lbDice: UILabel!
    
    
    @IBOutlet weak var lbRounds: UILabel!
    
    
    @IBOutlet weak var imgDie1: UIImageView!
    
    @IBOutlet weak var imgDie2: UIImageView!
    
    @IBOutlet weak var btnDice: UIButton!
    
    
    @IBOutlet weak var btnRounds: UIButton!	
    
    
    @IBOutlet weak var btnStart: UIButton!

    var dice: Int = 1
        var rounds: Int = 1
        var players: Int = 1
        
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }

    @IBAction func rollDice(_ sender: Any) {
        
        let n = Int.random(in: 1...6)
        lbDice.text = "\(n)"
        imgDie1.image = UIImage(named: "die\(n)")
    }
    
    @IBAction func rollRounds(_ sender: Any) {
        let n = Int.random(in: 1...6)
        lbRounds.text = "\(n)"
        imgDie2.image = UIImage(named: "die\(n)")
    }
    @IBAction func startGame(_ sender: Any) {
        if let diceInt = Int(lbDice.text!), let roundsInt = Int(lbRounds.text!), let playersInt = Int(txtPlayers.text!) {
                    dice = diceInt
                    rounds = roundsInt
                    players = playersInt
                } else {
                    dice = 1
                    rounds = 1
                    players = 1
                }
        UserDefaults.standard.set(dice, forKey: "numDice")
        UserDefaults.standard.set(rounds, forKey: "numRounds")
        UserDefaults.standard.set(players, forKey: "numPlayers")
    }
    
}
    

