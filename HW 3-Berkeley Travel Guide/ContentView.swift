//
//  ContentView.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/25/25.
//

import SwiftUI
import MapKit

// 區域
enum RegionCategory: Int, CaseIterable, Identifiable {
	case california, northAmerica, latinAmerica
	var id: Int { rawValue }

	var title: String {
		switch self {
		case .california:   return "加州 California"
		case .northAmerica: return "北美洲 North America"
		case .latinAmerica: return "拉丁美洲 Latin America"
		}
	}

	// Map region
	var region: MKCoordinateRegion {
		switch self {
		case .california:
			return .init(center: .init(latitude: 37.5, longitude: -120.5),
						 span: .init(latitudeDelta: 10, longitudeDelta: 10))
		case .northAmerica:
			return .init(center: .init(latitude: 39.5, longitude: -98.35), // 美國本土中心附近
						 span: .init(latitudeDelta: 50, longitudeDelta: 50))
		case .latinAmerica:
			return .init(center: .init(latitude:  -15.5, longitude: -75.0), // 拉丁美洲中間
						 span: .init(latitudeDelta: 50, longitudeDelta: 55))
		}
	}
}



//#Preview {
//	HomeView()
//}
