import SwiftUI

struct HomeView: View {
    let userName = "David"
    var namespace: Namespace.ID
    @State private var appear = false
    @State private var showNearestHospital = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Greeting + avatar
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Hi \(userName),")
                            .font(.mlTitle(28))
                        Text("How are you feeling today?")
                            .font(.mlBody(16))
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 48, height: 48)
                        .foregroundColor(.white)
                        .background(Circle().fill(Color.mlSoftBlue).frame(width: 56, height: 56))
                        .matchedGeometryEffect(id: "avatar", in: namespace)
                }
                .padding(.horizontal)
                
                // Quick Check Card
                CardView {
                    VStack(spacing: 14) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Quick Check")
                                    .font(.mlBody(14))
                                    .foregroundColor(.secondary)
                                Text("Analyze symptoms in seconds")
                                    .font(.mlTitle(18))
                            }
                            Spacer()
                        }
                        
                        HStack(spacing: 12) {
                            NavigationLink(destination: SymptomCheckerView(namespace: namespace)) {
                                VStack { Image(systemName: "stethoscope"); Text("Check") }
                                    .padding().frame(maxWidth: .infinity)
                                    .background(Color.white.opacity(0.06))
                                    .cornerRadius(12)
                            }
                            
                            NavigationLink(destination: HistoryView()) {
                                VStack { Image(systemName: "clock.fill"); Text("History") }
                                    .padding().frame(maxWidth: .infinity)
                                    .background(Color.white.opacity(0.04))
                                    .cornerRadius(12)
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .opacity(appear ? 1 : 0)
                .offset(y: appear ? 0 : 10)
                .animation(.easeOut.delay(0.08), value: appear)
                
                // Daily Tip Card
                CardView {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Daily Tip")
                                .font(.mlBody(14))
                                .foregroundColor(.secondary)
                            Text("Drink water regularly — small steps lead to healthy habits.")
                                .font(.mlBody(16))
                        }
                        Spacer()
                        Image(systemName: "lightbulb.fill")
                            .font(.title)
                            .foregroundColor(.yellow)
                    }
                }
                .padding(.horizontal)
                .opacity(appear ? 1 : 0)
                .offset(y: appear ? 0 : 10)
                .animation(.easeOut.delay(0.12), value: appear)
                
                // Nearest Hospital Button
                AnimatedButton(title: "Nearest Hospitals", systemImage: "cross.case.fill") {
                    showNearestHospital = true
                }
                .padding(.horizontal)
                .opacity(appear ? 1 : 0)
                .offset(y: appear ? 0 : 10)
                .animation(.easeOut.delay(0.16), value: appear)
                
                Spacer(minLength: 50)
            }
            .padding(.vertical)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.85)) { appear = true }
        }
        .sheet(isPresented: $showNearestHospital) {
            NearestHospitalView()
        }
    }
}
