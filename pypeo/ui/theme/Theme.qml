pragma Singleton
import QtQuick 2.15

QtObject {
    // =========================
    // COLORS — BACKGROUND
    // =========================
    readonly property color appBackground: "#1e1e1e"
    readonly property color panel: "#252526"
    readonly property color surface: "#2d2d30"
    readonly property color surfaceAlt: "#333337"
    readonly property color border: "#3f3f46"
    readonly property color divider: "#404040"

    // =========================
    // COLORS — CHART AREA
    // =========================
    readonly property color chartBackground: "#f4f4f4"
    readonly property color chartGrid: "#d6d6d6"
    readonly property color chartText: "#222222"

    // =========================
    // COLORS — TEXT
    // =========================
    readonly property color textPrimary: "#f1f1f1"
    readonly property color textSecondary: "#c7c7c7"
    readonly property color textMuted: "#9a9a9a"
    readonly property color textInverse: "#ffffff"

    // =========================
    // COLORS — ACTIONS
    // =========================
    readonly property color primary: "#3fb950"          // Run
    readonly property color primaryHover: "#46d160"
    readonly property color primaryPressed: "#2ea043"

    readonly property color danger: "#f85149"           // Delete
    readonly property color dangerHover: "#ff6a5f"
    readonly property color dangerPressed: "#da3633"

    // =========================
    // COLORS — STATES
    // =========================
    readonly property color disabledBg: "#3a3a3a"
    readonly property color disabledText: "#6f6f6f"

    // =========================
    // SPACING
    // =========================
    readonly property int spacingXS: 4
    readonly property int spacingSM: 8
    readonly property int spacingMD: 12
    readonly property int spacingLG: 16
    readonly property int spacingXL: 24

    // =========================
    // PADDING
    // =========================
    readonly property int paddingSM: 6
    readonly property int paddingMD: 8

    // =========================
    // RADIUS
    // =========================
    readonly property int radiusSM: 4
    readonly property int radiusMD: 6
    readonly property int radiusLG: 10

    // =========================
    // TYPOGRAPHY
    // =========================
    readonly property int fontXS: 11
    readonly property int fontSM: 13
    readonly property int fontMD: 14
    readonly property int fontLG: 17
    readonly property int fontXL: 20
}