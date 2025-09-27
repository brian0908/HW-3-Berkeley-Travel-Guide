//
//  LatinAmericaView.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI
import MapKit

struct LatinAmericaView: View {
	@State private var selectedIndex: Int = 0
	@State private var camera: MapCameraPosition = .region(
		MKCoordinateRegion(
			center: CLLocationCoordinate2D(latitude: 37.715, longitude: -119.676), // Yosemite
			span: MKCoordinateSpan(latitudeDelta: 6, longitudeDelta: 6)
		)
	)

	private let spots: [Spot] = [
		.init(
			name: "墨西哥 墨西哥城",
			intro: "世界最大都市之一，融合古老阿茲特克文明與現代拉丁文化。推薦參觀大教堂、國家廣場、國家人類學博物館、Xochimilco 游船，可搭公車造訪 Teotihuacan 金字塔。",
			address: "Ciudad de Mexico, Mexico",
			traveltime: "從 SFO 機場直飛約 4.5 小時",
			coordinate: .init(latitude: 19.4326, longitude: -99.1332),
			season: "全年適合，春秋氣候最佳；夏季多雨",
			caution: "海拔 2200 公尺；部分區域治安需注意",
			imageName: "mexicocity"
		),
		.init(
			name: "瓜地馬拉 Antigua & Tikal",
			intro: "安提瓜是西班牙殖民古城，可挑戰 Acatenango 火山健行。Tikal 為中美洲最壯觀的瑪雅遺址，藏身於瓜國北部熱帶叢林中。",
			address: "Antigua & Tikal, Guatemala",
			traveltime: "從 SFO 至瓜地馬拉市約 6 小時，再轉車 1~2 小時可達 Antigua；飛往 Tikal 需國內航班約 1 小時",
			coordinate: .init(latitude: 17.2216, longitude: -89.6237), // Tikal 位置
			season: "11 月到 4 月乾季最適合旅遊",
			caution: "火山健行需導遊陪同；Tikal 蚊蟲多請準備防蚊液",
			imageName: "guatemala"
		),
		.init(
			name: "薩爾瓦多 聖薩爾瓦多市",
			intro: "中美洲最小的國家首都，可參觀國家宮殿、大教堂。附近有許多火山，是自然與城市兼具的旅遊點。",
			address: "San Salvador, El Salvador",
			traveltime: "從 SFO 至聖薩爾瓦多市約 6 小時直飛，從瓜地馬拉市搭跨國巴士約6小時",
			coordinate: .init(latitude: 13.6929, longitude: -89.2182),
			season: "11 月到 4 月乾季最適合",
			caution: "持臺灣護照須事先至他國大使館申請簽證",
			imageName: "elsalvador"
		),
		.init(
			name: "秘魯 馬丘比丘",
			intro: "世界新七大奇蹟之一，隱身於安地斯山脈的印加古城。可搭火車或健行印加古道抵達。",
			address: "Machu Picchu, Peru",
			traveltime: "從 SFO 至利馬約 8 小時，再轉國內班機至庫斯科，再轉火車或健行",
			coordinate: .init(latitude: -13.1631, longitude: -72.5450),
			season: "5~9 月乾季最佳；雨季（11~3 月）不適合健行",
			caution: "海拔約 2000 公尺；門票需提前數月預訂",
			imageName: "machupicchu"
		),
		.init(
			name: "玻利維亞 烏尤尼鹽湖",
			intro: "世界最大鹽沼，雨季時形成夢幻天空之鏡，乾季可觀賞壯麗鹽田與火山景觀，是攝影愛好者的天堂。",
			address: "Uyuni, Bolivia",
			traveltime: "從 SFO 至秘魯利馬轉機至拉巴斯，再過夜巴士約 9 小時可達 Uyuni",
			coordinate: .init(latitude: -20.1338, longitude: -67.4891),
			season: "1~3 月雨季可拍天空之鏡，7~10 月乾季適合越野",
			caution: "海拔 3650 公尺，注意高原反應；氣溫早晚溫差大",
			imageName: "uyuni"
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
