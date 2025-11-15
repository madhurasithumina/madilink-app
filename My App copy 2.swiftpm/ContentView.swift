import SwiftUI

struct ContentView: View {
    @Namespace var animationNamespace
    
    var body: some View {
        NavigationView {
            TabView {
                HomeView(namespace: animationNamespace)
                    .tabItem { Label("Home", systemImage: "house.fill") }
                
                SymptomCheckerView(namespace: animationNamespace)
                    .tabItem { Label("Check", systemImage: "waveform.path.ecg") }
                
                HistoryView()
                    .tabItem { Label("History", systemImage: "clock.fill") }
            }
        }
    }
}
