//
//  CachedAsyncImage.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

struct CachedAsyncImage<Placeholder: View, Failure: View>: View {
    
    enum ShapeType {
        case circle
        case rectangle(cornerRadius: CGFloat = 8)
    }
    
    @Environment(\.imageCache) private var cache
    
    private let url: URL?
    private let size: CGSize
    private let shadowRadius: CGFloat
    private let shape: ShapeType
    private let placeholder: () -> Placeholder
    private let failure: () -> Failure
    
    @State private var image: UIImage?
    @State private var isLoading = false
    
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
        content
            .frame(width: size.width, height: size.height)
            .clipShape(shapeView)
            .shadow(radius: shadowRadius)
            .onAppear { loadImage() }
    }
    
    @ViewBuilder
    private var content: some View {
        if let uiImage = image {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else if isLoading {
            placeholder()
        } else {
            failure()
        }
    }
    
    private var shapeView: AnyShape {
        switch shape {
        case .circle:
            AnyShape(Circle())
        case .rectangle(let radius):
            AnyShape(RoundedRectangle(cornerRadius: radius))
        }
    }
    
    private func loadImage() {
        guard let url else { return }
        
        if let cached = cache.get(forKey: url.absoluteString) {
            self.image = cached
            return
        }
        
        isLoading = true
        Task {
            defer { isLoading = false }
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let uiImage = UIImage(data: data) {
                    cache.set(uiImage, forKey: url.absoluteString)
                    await MainActor.run { self.image = uiImage }
                } else {
                    Logger.debug("Failed to decode image from: \(url.absoluteString)")
                }
            } catch {
                Logger.debug("Image download failed: \(error.localizedDescription)")
            }
        }
    }
}
