//
//  NorthAmericaView.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI
import MapKit

struct NorthAmericaView: View {
	@State private var selectedIndex: Int = 0
	@State private var camera: MapCameraPosition = .region(
		MKCoordinateRegion(
			center: CLLocationCoordinate2D(latitude: 37.715, longitude: -119.676), // Yosemite
			span: MKCoordinateSpan(latitudeDelta: 6, longitudeDelta: 6)
		)
	)

	private let spots: [Spot] = [
		.init(
			name: "加拿大西北領地 黃刀鎮",
			intro: "鄰近北極圈，世界上最容易看到極光的小鎮之一，冬季除了賞極光可體驗狗拉雪橇、冰釣、雪地摩托車等活動，每年三月舉行冰雕節，可以參觀冰城堡。",
			address: "Yellowknife, NWT, Canada",
			traveltime: "從SFO機場經溫哥華轉機約 8 小時",
			coordinate: .init(latitude: 62.454366, longitude: -114.381995),
			season: "3月底春假時期最適合，溫度介於-30~0度之間，可以參與冰雕節",
			caution: "冬季氣溫極低，請準備足夠的禦寒衣物",
			imageName: "yellowknife"
		),
		.init(
			name: "科羅拉多州 洛磯山脈國家公園",
			intro: "美國最古老的國家公園之一，擁有壯麗的山脈、湖泊與野生動物。適合健行、露營與觀賞野生動物。",
			address: "Rocky Mountain National Park, CO",
			traveltime: "從SFO機場至丹佛約2.5小時，再開車1.5小時",
			coordinate: .init(latitude: 40.395474, longitude: -105.675027),
			season: "夏季適合健行，冬季可賞雪",
			caution: "冬季降雪後山區道路封閉無法造訪高原地區，需要租四輪驅動汽車否則會打滑",
			imageName: "rockymountain"
		),
		.init(
			name: "伊利諾州 芝加哥",
			intro: "密西根湖畔的美國建築之都與爵士藍調重鎮。推薦造訪千禧公園 The Bean、Art Institute、運河建築遊船等",
			address: "Chicago, IL",
			traveltime: "從 SFO 機場直飛約 4 小時",
			coordinate: .init(latitude: 41.8781, longitude: -87.6298),
			season: "春秋舒適，冬季嚴寒",
			caution: "冬季風大低溫請注意保暖；市中心停車昂貴，建議搭乘 CTA 地鐵與巴士",
			imageName: "chicago"
		),
		.init(
			name: "麻薩諸塞州 波士頓",
			intro: "美國歷史文化名城。推薦走自由之路 Freedom Trail 了解美國早期歷史、哈佛大學、MIT 也可參觀。",
			address: "Boston, MA",
			traveltime: "從 SFO 機場直飛約 6 小時",
			coordinate: .init(latitude: 42.3601, longitude: -71.0589),
			season: "秋季最宜（賞楓）、夏季涼爽；冬季可能有暴風雪",
			caution: "市區路況較複雜且停車不易，建議以地鐵 (T) 為主；冬季請留意航班延誤",
			imageName: "boston"
		),
		.init(
			name: "紐約市",
			intro: "推薦造訪 911 紀念博物館、聯合國總部、大都會博物館、看 Hamilton 音樂劇等",
			address: "New York, NY",
			traveltime: "從SFO機場直飛約 5 小時",
			coordinate: .init(latitude: 40.717414, longitude: -74.00884),
			season: "一年四季皆適合，冬季較冷",
			caution: "參觀聯合國總部請備妥美國駕照或台胞證",
			imageName: "ny"
		),
		.init(
			name: "華盛頓特區",
			intro: "推薦參觀政府機構如白宮、國會山莊，以及 National Mall 兩旁免費的史密森尼博物館群等",
			address: "Washington D.C.",
			traveltime: "從SFO機場直飛約 5 小時，從紐約搭火車約 3 小時",
			coordinate: .init(latitude: 38.892123, longitude: -77.00628),
			season: "春季可賞櫻花",
			caution: "部分政府機關參訪需提前上網預約",
			imageName: "dc"
		),
		.init(
			name: "喬治亞州 亞特蘭大",
			intro: "曾經舉辦奧運的美國東南大城，推薦參觀卡特總統博物館、馬丁路德金恩歷史街區，了解黑人歷史與文化。",
			address: "Atlanta, GA",
			traveltime: "從SFO機場直飛約 4.5 小時",
			coordinate: .init(latitude: 33.753925, longitude: -84.387416),
			season: "氣候與臺灣類似，ㄧ年四季皆適合，夏季較熱",
			caution: "亞特蘭大機場為美國最大機場，搭機請預留充足時間",
			imageName: "atlanta"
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
