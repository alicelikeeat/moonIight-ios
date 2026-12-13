import SwiftUI

/// 月光的设计令牌：颜色、圆角、间距和动画只在这里定义一次。
/// 这一版的数值尽量贴近原来散落在各页面的写法，目的是先统一来源，界面基本不变。
/// 以后调整整体风格（例如 Liquid Glass 的金色/银色主色），只需要改这里。
enum MoonTheme {
    // MARK: - 颜色

    /// 页面底色，跟随系统浅色/深色。
    static var background: Color { Color(uiColor: .systemGroupedBackground) }
    /// 卡片、列表行等实色内容层的底色。
    static var cardBackground: Color { Color(uiColor: .secondarySystemGroupedBackground) }
    /// 月光的品牌强调色（原 MoonStyle.accent）。
    static var accent: Color { Color(red: 0.48, green: 0.45, blue: 0.30) }
    /// 次要文字。
    static var muted: Color { .secondary }
    /// 玻璃表面上的细描边。
    static var glassStroke: Color { .white.opacity(0.3) }
    /// 媒体卡片等需要更清楚边界时的描边。
    static var glassStrokeStrong: Color { .white.opacity(0.55) }

    // MARK: - 圆角

    enum Radius {
        /// 缩略图、小按钮、小输入框。
        static let small: CGFloat = 14
        /// 媒体卡片、列表卡片、气泡。
        static let medium: CGFloat = 20
        /// 大面板、空状态、资料卡。
        static let large: CGFloat = 24
        /// 全屏级别的大容器（例如地图）。
        static let extraLarge: CGFloat = 30
    }

    // MARK: - 间距（4 的倍数，本版只定义，尚未替换）

    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xLarge: CGFloat = 24
    }

    // MARK: - 动画（兼容 iOS 16）

    enum Motion {
        /// 按下反馈。
        static var press: Animation { .easeOut(duration: 0.12) }
        /// 显示/隐藏控件、切换小状态。
        static var quick: Animation { .easeOut(duration: 0.2) }
        /// 导航栏出现/收起、较大的布局变化。
        static var standard: Animation { .easeOut(duration: 0.28) }
        /// 菜单、面板弹出等平稳的弹簧。
        static var spring: Animation { .spring(response: 0.3, dampingFraction: 0.82) }
        /// 带一点回弹的强调动画（底栏选中、圆环展开）。
        static var bouncy: Animation { .spring(response: 0.3, dampingFraction: 0.68) }
    }
}

extension RoundedRectangle {
    /// 统一使用连续曲率圆角，和系统控件的形状一致。
    static func moon(_ radius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
    }
}
