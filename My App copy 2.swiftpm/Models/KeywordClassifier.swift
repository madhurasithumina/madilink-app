import Foundation

struct KeywordClassifier {
    static let rules: [String: [String]] = [
        "Common Cold": ["sneeze","runny nose","congestion","stuffy nose","sneezing","nasal"],
        "Flu": ["fever","chills","body ache","muscle ache","high fever","sore throat"],
        "Migraine": ["one-sided","sensitivity to light","nausea","throbbing headache","migraine","aura"],
        "COVID-19": ["loss of taste","loss of smell","dry cough","shortness of breath","covid","coronavirus","sore throat","fever"],
        "Stomach upset": ["nausea","vomit","vomiting","diarrhea","stomach pain","abdominal pain"],
        "Allergy": ["itchy","watery eyes","hives","rash","allergic","sneezing","itching"],
        "Musculoskeletal Pain": ["back pain","shoulder pain","joint pain","muscle pain","sprain","strain"]
    ]
    
    static func predict(_ text: String) -> (condition: String, score: Double) {
        let lc = text.lowercased()
        var scoreMap: [String: Int] = [:]
        for (condition, keywords) in rules {
            var hits = 0
            for kw in keywords { if lc.contains(kw) { hits += 1 } }
            scoreMap[condition] = hits
        }
        let best = scoreMap.max { a, b in a.value < b.value } ?? ("Unknown", 0)
        let condition = best.key
        let hits = best.value
        let denom = rules[condition]?.count ?? 1
        let score = denom > 0 ? Double(hits) / Double(denom) : 0.0
        if hits == 0 { return ("Unknown", 0.0) }
        return (condition, min(score, 1.0))
    }
}
