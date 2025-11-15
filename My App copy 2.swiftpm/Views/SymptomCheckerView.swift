import SwiftUI
import CoreData

struct SymptomCheckerView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var vm = SymptomCheckerVM()
    var namespace: Namespace.ID
    @State private var appear = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        VStack {
            HStack {
                Text("Symptom Checker")
                    .font(.mlTitle(22))
                Spacer()
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 36, height: 36)
                    .matchedGeometryEffect(id: "avatar", in: namespace)
            }.padding()
            
            CardView {
                VStack(spacing: 12) {
                    TextEditor(text: $vm.inputText)
                        .frame(height: 140)
                        .cornerRadius(12)
                        .padding(4)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.3)))
                    
                    HStack {
                        ForEach(["Fever","Cough","Pain","Fatigue"], id: \.self) { cat in
                            Button(cat) {
                                vm.inputText += vm.inputText.isEmpty ? cat.lowercased() : " \(cat.lowercased())"
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                    
                    AnimatedButton(title: vm.isAnalyzing ? "Analyzing…" : "Analyze Symptoms", systemImage: "bolt.heart") {
                        vm.analyze { condition, advice, originalText in
                            // Save to Core Data
                            let record = HealthRecord(context: viewContext)
                            record.id = UUID()
                            record.date = Date()
                            record.symptomText = originalText
                            record.predictedCondition = condition
                            record.advice = advice
                            try? viewContext.save()
                            
                            // Show alert creatively
                            alertMessage = "Condition: \(condition)\nAdvice: \(advice ?? "Stay safe")"
                            showAlert = true
                        }
                    }
                }
            }
            .padding()
            .opacity(appear ? 1 : 0)
            .offset(y: appear ? 0 : 10)
            .animation(.spring(response: 0.5, dampingFraction: 0.8), value: appear)
            
            Spacer()
        }
        .onAppear { withAnimation { appear = true } }
        .alert("Analysis Result", isPresented: $showAlert, actions: {
            Button("OK", role: .cancel) {}
        }, message: {
            Text(alertMessage)
        })
    }
}
