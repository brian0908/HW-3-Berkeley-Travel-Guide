//
//  SpotCard.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//

import SwiftUI
import MapKit

struct SpotCard: View {
	let spot: Spot
	@Environment(\.openURL) private var openURL
	var cardHeight: CGFloat = 350

	var body: some View {
		VStack(spacing: 2) {
			ZStack {
				if let name = optionalImageName, UIImage(named: name) != nil {
					Image(name)
						.resizable()
						.scaledToFill()
						.frame(height: 140)
						.clipped()
						.clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
				} else {
					RoundedRectangle(cornerRadius: 22, style: .continuous)
						.fill(
							LinearGradient(colors: [.gray.opacity(0.38), .black.opacity(0.28)],
										   startPoint: .topLeading, endPoint: .bottomTrailing)
						)
						.overlay(
							Image(systemName: "photo.on.rectangle.angled")
								.resizable()
								.scaledToFit()
								.frame(width: 90, height: 120)
								.foregroundStyle(.white.opacity(0.9))
						)
						.frame(height: 140)
				}
			}

			// 內容
			ScrollView {
				VStack(alignment: .leading, spacing: 8) {
					Label(spot.address, systemImage: "mappin.and.ellipse")
						.font(.subheadline)
						.foregroundStyle(.secondary)

					Label(spot.traveltime, systemImage: "suitcase.rolling")
						.font(.subheadline)
						.foregroundStyle(.secondary)

					Text(spot.intro)
						.font(.body)
						.foregroundStyle(.primary)
						.fixedSize(horizontal: false, vertical: true)

					Divider()

					Label(spot.season, systemImage: "sun.max")
						.font(.subheadline.bold())
						.foregroundStyle(.primary)

					Label(spot.caution, systemImage: "exclamationmark.triangle")
						.font(.subheadline.bold())
						.foregroundStyle(.primary)

					// 固定連到 Yosemite
					HStack(spacing: 30) {
						GlassButton(icon: "safari", title: "旅遊資訊") {
							if let url = URL(string: "https://www.nps.gov/yose/planyourvisit/index.htm") {
								openURL(url)
							}
						}

						GlassButton(icon: "map", title: "地圖路線") {
							if let url = URL(string: "https://maps.apple/p/QTkDSPDk-bjt~n") {
								openURL(url)
							}
						}
					}
					.frame(maxWidth: .infinity, alignment: .center)
					.padding(.top, 6)
				}
				.frame(maxWidth: .infinity, alignment: .leading)
				.padding(12)
			}
		}
		.frame(height: cardHeight)
		.glassEffect(.regular.interactive(), in: .rect(cornerRadius: 22))
		.padding(.horizontal, 16)
	}

	private var optionalImageName: String? {
		(Mirror(reflecting: spot).children.first { $0.label == "imageName" }?.value as? String)
	}
}

//#Preview{
//	CaliforniaView()
//}
