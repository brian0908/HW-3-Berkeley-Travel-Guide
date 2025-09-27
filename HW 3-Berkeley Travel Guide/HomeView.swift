//
//  HomeView.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI
import MapKit
import CoreLocation

//Mark: 地圖轉換
struct HomeView: View {
	@State private var selected: RegionCategory = .california
	@State private var cameraPosition: MapCameraPosition = .region(RegionCategory.california.region)

	var body: some View {
		ZStack {
			// 背景地圖
			Map(position: $cameraPosition, interactionModes: [.all])
				.ignoresSafeArea()
				.mapControls { MapCompass(); MapScaleView() }
				.mapStyle(.hybrid)

			// 半透明漸層覆蓋
			LinearGradient(colors: [.black.opacity(0.15), .black.opacity(0.35)],
						   startPoint: .top, endPoint: .bottom)
				.ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 4) {
				// 標題
				VStack(alignment: .leading, spacing: 4) {
					Text("UC Berkeley")
						.font(.title)
						.foregroundStyle(.white)
						.shadow(radius: 8)

					Text("交換學生旅遊全攻略")
						.font(.largeTitle.bold())
						.foregroundStyle(.white)
						.shadow(radius: 8)
				}
				.padding(.leading, 12)
				.background(alignment: .leading) {
					Rectangle()
						.fill(.white)
						.frame(width: 5)
						.opacity(0.9)
				}

				Spacer(minLength: 0)

				// 三張卡片的 TabView
				TabView(selection: $selected) {
					RegionCard(category: .california) { CaliforniaView() }
						.tag(RegionCategory.california)

					RegionCard(category: .northAmerica) { NorthAmericaView() }
						.tag(RegionCategory.northAmerica)

					RegionCard(category: .latinAmerica) { LatinAmericaView() }
						.tag(RegionCategory.latinAmerica)
				}
				.tabViewStyle(.page(indexDisplayMode: .automatic))
				.frame(height: 450)
				.onChange(of: selected) { _, newValue in
					withAnimation(.easeInOut(duration: 0.8)) {
						cameraPosition = .region(newValue.region)
					}
				}
			}
			.padding(.horizontal)
			.padding(.top, 28)
		}
		.onAppear { cameraPosition = .region(selected.region) }
	}
}

//區域圖卡
struct RegionCard<Destination: View>: View {
	let category: RegionCategory
	@ViewBuilder var destination: () -> Destination

	private var imageName: String {
		switch category {
		case .california:   return "california"
		case .northAmerica: return "north america" 
		case .latinAmerica: return "latin america"
		}
	}

	var body: some View {
		VStack(spacing: 16) {
			ZStack {
				RoundedRectangle(cornerRadius: 20, style: .continuous)
					.glassEffect(.clear.interactive(), in: .rect(cornerRadius: 20))
					.frame(width: 370, height: 370)

				VStack(spacing: 12) {
					ZStack {
						Image(imageName)
							.resizable()
							.scaledToFill()
							.frame(width: 340, height: 230)
							.clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
							.overlay(
								RoundedRectangle(cornerRadius: 20, style: .continuous)
									.stroke(.white.opacity(0.12), lineWidth: 1)
							)
							.accessibilityLabel(Text(category.title))

					}
					.frame(width: 340, height: 230)
					.overlay(alignment: .topLeading) {
						Text(category.title)
							.font(.headline.weight(.bold))
							.padding(.horizontal, 12)
							.padding(.vertical, 6)
							.background(Capsule().glassEffect(.regular.interactive()))
							.overlay(Capsule().stroke(.white.opacity(0.18), lineWidth: 1))
							.padding(10)
					}
					Text(hint)
						.font(.subheadline.bold())
						.foregroundStyle(.white.opacity(0.9))
						.frame(maxWidth: .infinity, alignment: .leading)
						.frame(width: 340, alignment: .leading)
					
					ZStack {
						Capsule(style: .continuous)
							.glassEffect(.regular.tint(.blue.opacity(0.6)).interactive())
							.frame(width: 330, height: 56)

						NavigationLink(destination: destination()) {
							HStack(spacing: 8) {
								Image(systemName: "location.fill")
									.symbolEffect(.breathe)
								Text("前往").font(.headline)
							}
							.foregroundStyle(.white)
							.frame(width: 330, height: 56)
							.contentShape(RoundedRectangle(cornerRadius: 12))
						}
					}
					.shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 6)
				}
				.frame(width: 370)
			}
			.padding(.top, 4)
		}
	}

	private var hint: String {
		switch category {
		case .california:   return "舊金山、優勝美地國家公園、一號公路 road trip、Lake Tahoe..."
		case .northAmerica: return "紐約、波士頓、華盛頓、芝加哥、亞特蘭大、丹佛洛磯山脈、加拿大黃刀鎮極光..."
		case .latinAmerica: return "秘魯馬丘比丘、玻利維亞烏尤尼鹽沼、瓜地馬拉瑪雅金字塔、薩爾瓦多、墨西哥城..."
		}
	}
}

//#Preview{
//	HomeView()
//}
