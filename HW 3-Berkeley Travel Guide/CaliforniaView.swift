//
//  CaliforniaView.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI
import MapKit

struct CaliforniaView: View {
	@State private var selectedIndex: Int = 0
	@State private var camera: MapCameraPosition = .region(
		MKCoordinateRegion(
			center: CLLocationCoordinate2D(latitude: 37.715, longitude: -119.676), // Yosemite
			span: MKCoordinateSpan(latitudeDelta: 6, longitudeDelta: 6)
		)
	)

	private let spots: [Spot] = [
		.init(
			name: "Yosemite National Park",
			intro: "優勝美地谷地有 Tunnel View, El Capitan、Half Dome 與 Bridal Veil 瀑布等許多景點，高原地區有冰河地形與展望點可以健行。",
			address: "Yosemite Valley, CA",
			traveltime: "從 Berkeley 出發車程約 3 小時 30 分",
			coordinate: .init(latitude: 37.715, longitude: -119.676),
			season: "春季瀑布水量較豐沛，冬季可賞雪",
			caution: "春夏旺季請提早入園並注意停車，冬季高原山區道路封閉無法通行",
			imageName: "yosemite"
		),
		.init(
			name: "Lake Tahoe",
			intro: "矽谷工程師的度假勝地，冬季滑雪、夏季水上活動與步道健行的好去處。湖水清澈，環湖公路風景優美。",
			address: "South Lake Tahoe, CA",
			traveltime: "從 Berkeley 出發車程約 3 小時 30 分",
			coordinate: .init(latitude: 38.9399, longitude: -119.9772),
			season: "冬季適合滑雪、夏季適合登山健行",
			caution: "滑雪雪票昂貴，建議春夏季提前預訂",
			imageName: "tahoe"
		),
		.init(
			name: "加州一號公路",
			intro: "全美最著名的海岸公路，適合朋友一起租車自駕，沿途可欣賞壯麗的太平洋海景與崎嶇的懸崖地形。",
			address: "California Highway 1, CA",
			traveltime: "約 3 小時 30 分",
			coordinate: .init(latitude: 36.460968, longitude: -121.925111),
			season: "一年四季皆適合，秋季採南瓜、春季賞海芋",
			caution: "道路可能因落石封閉，請注意路況資訊",
			imageName: "highway1"
		),
		.init(
			name: "舊金山市區",
			intro: "市區有金門大橋、漁人碼頭、九曲花街等著名景點，也可以看到吸毒的「殭屍」與遊民。另外也有豐富的體育賽事，例如 Oracle Park 棒球賽",
			address: "San Francisco, CA",
			traveltime: "從 Berkeley 搭公車一小時，BART 半小時",
			coordinate: .init(latitude: 37.782855, longitude: -122.417392),
			season: "一年四季皆適合，冬季海邊風大寒冷",
			caution: "不要和遊民對到眼，否則可能會被打",
			imageName: "sf"
		)
		
	]

	var body: some View {
		ZStack {
			Map(position: $camera) {
				ForEach(spots) { s in
					Marker(s.name,
						   systemImage: "mappin.circle.fill",
						   coordinate: s.coordinate)
						.tint(.red)
				}
			}
			.ignoresSafeArea()
			.mapControls {
				MapCompass()
				MapScaleView()
			}

			LinearGradient(colors: [.black.opacity(0.12), .black.opacity(0.30)],
						   startPoint: .top, endPoint: .bottom)
				.ignoresSafeArea()

			VStack(spacing: 24) {

				TabView(selection: $selectedIndex) {
					ForEach(spots.indices, id: \.self) { i in
						VStack(spacing: 10) {
							Text(spots[i].name)
								.font(.headline.weight(.semibold))
								.padding(.horizontal, 12)
								.padding(.vertical, 6)
								.glassEffect(.regular.interactive())
								.clipShape(Capsule())

							SpotCard(spot: spots[i])
						}
						.tag(i)
						.padding(.horizontal, 16)
					}
				}
				.tabViewStyle(.page(indexDisplayMode: .automatic))
				.frame(height: 450)

				.onChange(of: selectedIndex) { _, newIndex in
					withAnimation(.easeInOut(duration: 0.8)) {
						camera = .region(
							MKCoordinateRegion(
								center: spots[newIndex].coordinate,
								span: .init(latitudeDelta: 6, longitudeDelta: 6)
							)
						)
					}
				}
				.offset(y:200)
			}
		}
		.onAppear {
			camera = .region(
				MKCoordinateRegion(
					center: spots[selectedIndex].coordinate,
				span: .init(latitudeDelta: 6, longitudeDelta: 6)
				)
			)
		}
		.navigationBarTitleDisplayMode(.automatic)
	}
}

//#Preview{
//	CaliforniaView()
//}
