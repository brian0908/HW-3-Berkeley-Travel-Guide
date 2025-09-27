//
//  GlassButton.swift
//  HW 3-Berkeley Travel Guide
//
//  Created by Brian Lee on 9/26/25.
//


import SwiftUI

struct GlassButton: View {
	let icon: String
	let title: String
	var action: () -> Void

	var body: some View {
		Button(action: action) {
			HStack(spacing: 5) {
				Image(systemName: icon)
					.font(.system(size: 20, weight: .semibold))
					.foregroundStyle(.gray)
					.symbolEffect(.scale)
				

				Text(title)
					.font(.subheadline.weight(.semibold))
					.foregroundStyle(.blue)
			}
			.foregroundStyle(.white)
			.frame(minWidth: 120, minHeight: 44)
			.contentShape(RoundedRectangle(cornerRadius: 22))
		}
		.glassEffect(.regular.interactive(), in: .rect(cornerRadius: 22))
		.overlay(
			RoundedRectangle(cornerRadius: 22)
				.stroke(.white.opacity(0.2), lineWidth: 1)
		)
		.shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 4)
		.buttonStyle(GlassButtonStyle())
	}
}

struct GlassButtonStyle: ButtonStyle {
	func makeBody(configuration: Configuration) -> some View {
		configuration.label
			.scaleEffect(configuration.isPressed ? 0.96 : 1.0)
			.animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
			.sensoryFeedback(.impact, trigger: configuration.isPressed)
	}
}
