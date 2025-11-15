import Foundation
import MapKit

struct HospitalLocation: Identifiable {
    let id = UUID()
    let placemark: MKPlacemark
}
