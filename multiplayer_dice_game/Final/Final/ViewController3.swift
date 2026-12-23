import UIKit

class ViewController3: UIViewController {
    
    var scores:[Int:Int] = [:]
    var players: Int = 1
    
    @IBOutlet weak var lbPlayers: UILabel!
    
    @IBOutlet weak var lbScores: UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let storedRounds = UserDefaults.standard.object(forKey: "players") as? Int {
            players = storedRounds
        } else {
            players = 1
        }
        if let scoresArray = UserDefaults.standard.array(forKey: "scores") as? [[String: Any]] {
            scores = [:]
            for item in scoresArray {
                if let idString = item["id"] as? String, var id = Int(idString), let value = item["value"] as? Int {
                    scores[id] = value
                }
            }
        }
        
               var playersText = ""
               var scoresText = ""
               
               for player in 1...players {
                   playersText += "Player \(player)\n"
                   scoresText += "\(scores[player] ?? 0) points\n"
               }
               
               lbPlayers.text = playersText
               lbScores.text = scoresText
        }
            
        }
        
        

