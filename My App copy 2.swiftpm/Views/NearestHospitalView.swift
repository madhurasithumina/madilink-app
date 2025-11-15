import SwiftUI
import MapKit

struct NearestHospitalView: View {
    @State private var hospitals: [HospitalLocation] = []
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 6.9271, longitude: 79.8612),
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    
    var body: some View {
        VStack {
            Map(coordinateRegion: $region, annotationItems: hospitals) { hospital in
                MapMarker(coordinate: hospital.placemark.coordinate, tint: .red)
            }
            .frame(height: 300)
            .cornerRadius(16)
            .padding()
            
            List(hospitals) { hospital in
                VStack(alignment: .leading) {
                    Text(hospital.placemark.name ?? "Unnamed")
                        .font(.headline)
                    Text(hospital.placemark.title ?? "")
                        .font(.subheadline)
                }
                .onTapGesture {
                    let item = MKMapItem(placemark: hospital.placemark)
                    item.openInMaps()
                }
            }
        }
        .navigationTitle("Nearest Hospitals")
        .onAppear(perform: findHospitals)
    }
    
    func findHospitals() {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = "hospital"
        request.region = region
        
        let search = MKLocalSearch(request: request)
        search.start { response, error in
            guard let mapItems = response?.mapItems else { return }
            hospitals = mapItems.map { HospitalLocation(placemark: $0.placemark) }
            if let first = mapItems.first { region.center = first.placemark.coordinate }
        }
    }
}
