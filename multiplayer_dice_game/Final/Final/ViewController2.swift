import UIKit

class ViewController2: UIViewController {
    
    var scores:[Int:Int] = [:]
    
    
    @IBOutlet weak var lbRounds: UILabel!
    
    @IBOutlet weak var lbPlayer: UILabel!
    
    @IBOutlet weak var lbScore: UILabel!
    
    @IBOutlet weak var imgDie: UIImageView!
    
    @IBOutlet var btnRoll: UIView!
    
    
    var currentRound: Int = 1
    var currentDie: Int = 1
    var currentPlayer : Int = 1
    var dice: Int = 1
    var rounds: Int = 1
    var players: Int = 1
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let storedDice = UserDefaults.standard.object(forKey: "numDice") as? Int {
            dice = storedDice
        } else {
            dice = 1
        }
        
        if let storedRounds = UserDefaults.standard.object(forKey: "numRounds") as? Int {
            rounds = storedRounds
        } else {
            rounds = 1
        }
        
        if let storedPlayers = UserDefaults.standard.object(forKey: "numPlayers") as? Int {
            players = storedPlayers
        } else {
            players = 1
        }
        
        lbRounds.text = "1"
        lbPlayer.text = "1"
        lbScore.text = "0"
        
    }
    
    
    @IBAction func rollDie(_ sender: Any) {
        
        let n = Int.random(in: 1...6)
                
                
        if currentDie == 1  && currentRound == 1{
                    scores[currentPlayer] = n
                } else {
                    scores[currentPlayer] = (scores[currentPlayer] ?? 0) + n
                }
                
                imgDie.image = UIImage(named: "die\(n)")
                lbScore.text = "\(scores[currentPlayer] ?? 0)"
                
                
                if currentDie < dice {
                    currentDie += 1
                } else {
                    
                    if currentPlayer < players {
                        currentPlayer += 1
                        currentDie = 1
                    } else {
                        if currentRound < rounds {
                            currentRound += 1
                            currentPlayer = 1
                            currentDie = 1
                        }else{
                        
                        let scoresArray = scores.map { ["id": "\($0.key)", "value": $0.value] }
                        UserDefaults.standard.set(scoresArray, forKey: "scores")
                        UserDefaults.standard.set(players, forKey: "players")
                        
                        
                        let storyboard = UIStoryboard(name: "Main", bundle: nil)
                        if let destinationVC = storyboard.instantiateViewController(withIdentifier: "ViewController3") as? ViewController3 {
                            navigationController?.pushViewController(destinationVC, animated: true)
                            }
                        }
                    }
                    lbRounds.text = "\(currentRound)"
                    lbPlayer.text = "\(currentPlayer)"
                }
            }
        }


