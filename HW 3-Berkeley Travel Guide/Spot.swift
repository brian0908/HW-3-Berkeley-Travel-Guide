//
//  Spot.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI
import MapKit

struct Spot: Identifiable, Equatable, Hashable {
	let id = UUID()
	let name: String
	let intro: String
	let address: String
	let traveltime: String
	let coordinate: CLLocationCoordinate2D
	let season: String
	let caution: String
	let imageName: String

	static func == (lhs: Spot, rhs: Spot) -> Bool { lhs.id == rhs.id }
	func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
