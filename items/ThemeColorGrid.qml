import QtQuick
import JooyaQuick.Controls.Material
import Jooya

// Reusable accent-color picker: 20 Material swatches in a fixed 6-column grid.
// Positions are set explicitly in layout() so the grid is stable under RTL mirroring.
Item {
    id: root

    // The settings page mirrors the whole tree; the swatch grid positions its
    // cells explicitly, so mirroring must not be inherited here.
    LayoutMirroring.enabled: false
    LayoutMirroring.childrenInherit: false

    property int selectedColor: MaterialColors.Red
    property int columns: 6
    property int cellSize: 54
    property int swatchGap: 12

    signal colorPicked(int colorCode)

    readonly property int total: rep.count
    readonly property int rows: Math.max(1, Math.ceil(total / columns))
    readonly property real cellWidth: cellSize

    implicitHeight: rows * cellSize

    function layout() {
        for (var i = 0; i < rep.count; ++i) {
            var item = rep.itemAt(i);
            if (!item) continue;
            item.x = (i % columns) * root.cellWidth;
            item.y = Math.floor(i / columns) * root.cellSize;
            item.width = root.cellWidth;
            item.height = root.cellSize;
        }
    }

    onWidthChanged: layout()
    Component.onCompleted: layout()

    Repeater {
        id: rep
        model: MaterialStyle.colors

        delegate: Item {
            id: cell

            activeFocusOnTab: true

            readonly property bool isSelected: root.selectedColor === model.color
            readonly property bool isWhite: model.color === MaterialColors.White
            readonly property color swatchColor: model.colorName
            readonly property bool isLight: (swatchColor.r * 0.299 + swatchColor.g * 0.587 + swatchColor.b * 0.114) > 0.6

            function pick() {
                root.colorPicked(model.color);
            }

            Accessible.role: Accessible.Button
            Accessible.name: root.colorNameAt(index)
            Accessible.onPressAction: cell.pick()

            Keys.onReturnPressed: cell.pick()
            Keys.onSpacePressed: cell.pick()

            // Selection ring, animated in/out
            Rectangle {
                id: ring
                width: swatch.width + 6
                height: swatch.width + 6
                anchors.centerIn: swatch
                radius: width / 2
                color: "transparent"
                border.width: 2
                border.color: MaterialStyle.iconColor
                opacity: cell.isSelected ? 1 : 0
                scale: cell.isSelected ? 1 : 0.8
                visible: opacity > 0

                Behavior on opacity {
                    NumberAnimation { duration: MaterialStyle.showAnimation ? 160 : 0 }
                }
                Behavior on scale {
                    NumberAnimation {
                        duration: MaterialStyle.showAnimation ? 180 : 0
                        easing.type: Easing.OutBack
                    }
                }
            }

            // Swatch circle
            Rectangle {
                id: swatch
                width: Math.min(cell.width, cell.height) - root.swatchGap
                height: width
                anchors.centerIn: cell
                radius: width / 2
                color: cell.swatchColor
                border.width: cell.isWhite ? 1 : 0
                border.color: Qt.rgba(0, 0, 0, 0.18)
                scale: area.pressed ? 0.92 : (area.containsMouse ? 1.06 : 1)

                Behavior on scale {
                    NumberAnimation {
                        duration: MaterialStyle.showAnimation ? 120 : 0
                        easing.type: Easing.OutQuad
                    }
                }

                Canvas {
                    id: check
                    width: swatch.width * 0.46
                    height: swatch.height * 0.46
                    anchors.centerIn: parent
                    visible: cell.isSelected
                    opacity: cell.isSelected ? 1 : 0

                    onPaint: {
                        const ctx = getContext("2d");
                        ctx.reset();
                        ctx.strokeStyle = cell.isLight ? "#212121" : "#ffffff";
                        ctx.lineWidth = Math.max(2, width * 0.16);
                        ctx.lineCap = "round";
                        ctx.lineJoin = "round";
                        ctx.beginPath();
                        ctx.moveTo(width * 0.08, height * 0.52);
                        ctx.lineTo(width * 0.40, height * 0.82);
                        ctx.lineTo(width * 0.92, height * 0.20);
                        ctx.stroke();
                    }
                    onWidthChanged: requestPaint()
                    onHeightChanged: requestPaint()

                    Behavior on opacity {
                        NumberAnimation { duration: MaterialStyle.showAnimation ? 140 : 0 }
                    }
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: cell.pick()
                }
            }

            Connections {
                target: cell
                function onIsSelectedChanged() { check.requestPaint(); }
                function onIsLightChanged() { check.requestPaint(); }
            }
        }
    }

    function colorNameAt(i) {
        const names = [
            "قرمز", "صورتی", "بنفش", "بنفش تیره", "نیلی", "آبی",
            "آبی روشن", "فیروزه‌ای", "سبزآبی", "سبز", "سبز روشن", "لیمویی",
            "زرد", "کهربایی", "نارنجی", "نارنجی تیره", "قهوه‌ای", "خاکستری",
            "خاکستری مایل به آبی", "سفید"
        ];
        return (i >= 0 && i < names.length) ? names[i] : "";
    }
}
