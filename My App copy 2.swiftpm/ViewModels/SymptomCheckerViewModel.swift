import SwiftUI

class SymptomCheckerVM: ObservableObject {
    @Published var inputText = ""
    @Published var predictedCondition: String?
    @Published var adviceText: String?
    @Published var isAnalyzing = false
    
    func analyze(
        completion: @escaping (_ condition: String, _ advice: String?, _ originalText: String) -> Void = { _,_,_ in }
    ) {
        isAnalyzing = true
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        DispatchQueue.global(qos: .userInitiated).async {
            // Use your KeywordClassifier or later the CoreML wrapper
            let result = KeywordClassifier.predict(text)
            let condition = result.condition
            let advice = Self.advice(for: condition)
            
            DispatchQueue.main.async {
                self.predictedCondition = condition
                self.adviceText = advice
                self.isAnalyzing = false
                completion(condition, advice, text)
            }
        }
    }
    
    static func advice(for condition: String) -> String {
        switch condition {
        case "Flu": return "Rest, drink water, and take fever reducers as needed."
        case "Common Cold": return "Stay hydrated and rest. Use saline spray for congestion."
        case "Migraine": return "Rest in a dark room and avoid triggers."
        default: return "If symptoms worsen, consult a doctor."
        }
    }
}
