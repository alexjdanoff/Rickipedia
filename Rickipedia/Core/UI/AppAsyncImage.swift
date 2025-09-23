//
//  AppAsyncImage.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 23/9/25.
//

import SwiftUI

struct AppAsyncImage<Placeholder: View, Failure: View>: View {
    
    enum ShapeType {
        case circle
        case rectangle(cornerRadius: CGFloat = 8)
    }
    
    let url: URL?
    var size: CGSize
    var shadowRadius: CGFloat
    var shape: ShapeType
    private let placeholder: () -> Placeholder
    private let failure: () -> Failure
    
    @Environment(\.theme) private var theme
    
    init(
        url: URL?,
        size: CGSize = .init(width: 50, height: 50),
        shadowRadius: CGFloat = 0,
        shape: ShapeType = .circle,
        @ViewBuilder placeholder: @escaping () -> Placeholder = {
            ProgressView()
        },
        @ViewBuilder failure: @escaping () -> Failure = {
            Image(systemName: "person.fill.questionmark")
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .foregroundStyle(.gray)
        }
    ) {
        self.url = url
        self.size = size
        self.shadowRadius = shadowRadius
        self.shape = shape
        self.placeholder = placeholder
        self.failure = failure
    }
    
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .empty:
                placeholder()
                    .frame(width: size.width, height: size.height)
                    .background(theme.card)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: size.width, height: size.height)
            case .failure:
                failure()
                    .frame(width: size.width, height: size.height)
                    .background(theme.card)
            @unknown default:
                failure()
                    .frame(width: size.width, height: size.height)
                    .background(theme.card)
            }
        }
        .clipShape(shapeView)
        .shadow(radius: shadowRadius)
    }
    
    private var shapeView: AnyShape {
        switch shape {
        case .circle:
            AnyShape(Circle())
        case .rectangle(let radius):
            AnyShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
        }
    }
}

