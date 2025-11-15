import SwiftUI
import CoreData

struct HistoryView: View {
    // Get the view context from the environment
    @Environment(\.managedObjectContext) private var viewContext
    
    // Fetch HealthRecord items sorted by date (newest first)
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HealthRecord.date, ascending: false)],
        animation: .default)
    private var records: FetchedResults<HealthRecord>
    
    // For the share sheet (export)
    @State private var isSharePresented = false
    @State private var exportText: String = ""
    
    var body: some View {
        NavigationView {
            Group {
                if records.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "clock.arrow.circlepath")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                        Text("No history yet")
                            .font(.title3)
                        Text("Analyze symptoms to save entries here.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }.padding()
                } else {
                    List {
                        ForEach(records) { record in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(record.symptomText)
                                    .font(.headline)
                                
                                Text("Possible: \(record.predictedCondition)")
                                    .font(.subheadline)
                                
                                if let advice = record.advice, !advice.isEmpty {
                                    Text(advice)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Text(record.date, style: .date) + Text(" ") + Text(record.date, style: .time)
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: deleteItems)
                    }
                }
            }
            .navigationTitle("Symptom History")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: clearAll) {
                        Text("Clear All")
                    }.disabled(records.isEmpty)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        EditButton()
                        Button(action: exportRecords) {
                            Image(systemName: "square.and.arrow.up")
                        }.disabled(records.isEmpty)
                    }
                }
            }
            .sheet(isPresented: $isSharePresented) {
                ActivityView(activityItems: [exportText])
            }
        }
    }
    
    // Delete individual records
    private func deleteItems(at offsets: IndexSet) {
        offsets.map { records[$0] }.forEach(viewContext.delete)
        saveContext()
    }
    
    // Clear all stored history
    private func clearAll() {
        for r in records { viewContext.delete(r) }
        saveContext()
    }
    
    // Export records to a simple text block and open share sheet
    private func exportRecords() {
        var lines: [String] = []
        for r in records {
            let dateStr = DateFormatter.localizedString(from: r.date, dateStyle: .short, timeStyle: .short)
            let advice = r.advice ?? ""
            lines.append("Date: \(dateStr)\nSymptoms: \(r.symptomText)\nCondition: \(r.predictedCondition)\nAdvice: \(advice)\n---\n")
        }
        exportText = lines.joined(separator: "\n")
        isSharePresented = true
    }
    
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error.localizedDescription)")
        }
    }
}

// Simple UIActivityViewController wrapper for SwiftUI (works on iOS / Playgrounds)
struct ActivityView: UIViewControllerRepresentable {
    let activityItems: [Any]
    let applicationActivities: [UIActivity]? = nil
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
