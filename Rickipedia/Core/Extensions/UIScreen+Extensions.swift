//
//  UIScreen+Extensions.swift
//  Rickipedia
//
//  Created by Alexandru Jdanov on 17/9/25.
//

import SwiftUI

extension UIScreen {
    private static var keyWindow: UIWindow? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }
    }
    
    static var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }
    
    static var screenHeight: CGFloat {
        UIScreen.main.bounds.height
    }
    
    static var topSafeArea: CGFloat {
        keyWindow?.safeAreaInsets.top ?? 0
    }
    
    static var bottomSafeArea: CGFloat {
        keyWindow?.safeAreaInsets.bottom ?? 0
    }
    
    static var leadingSafeArea: CGFloat {
        keyWindow?.safeAreaInsets.left ?? 0
    }
    
    static var trailingSafeArea: CGFloat {
        keyWindow?.safeAreaInsets.right ?? 0
    }
    
    static var useSmallSpacing: Bool {
        screenHeight <= 750
    }
    
    static var useMediumSpacing: Bool {
        screenHeight == 736
    }
    
    static var useLargeSpacing: Bool {
        screenHeight >= 896
    }
}
