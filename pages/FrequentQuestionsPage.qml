import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Jooya
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import "../items"

Page {
    id: root
    objectName: "FrequentQuestionsPage"

    readonly property color accent: "#e31b2a"
    readonly property color accentLight: "#ff3b4a"
    readonly property color gold: "#f5c542"
    readonly property color cardBg: MaterialStyle.isDark ? "#15161d" : "#ffffff"
    readonly property color cardBorder: MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.09) : Qt.rgba(15, 23, 42, 0.07)
    readonly property color textMain: MaterialStyle.isDark ? "#f7f7fb" : "#1a1f2e"
    readonly property color textMuted: MaterialStyle.isDark ? "#a7acb9" : "#5a6270"
    readonly property real pageWidth: Math.min(root.width, 940) - 20

    property int expandedIndex: 0
    property string searchText: ""

    readonly property var faqItems: [
        {
            "idx": 0,
            "q": "آخرین مدل‌های خودروهای لوکس موجود است؟",
            "a": "بله، نمایشگاه گالری علی همواره جدیدترین مدل‌ها را در اختیار مشتریان قرار می‌دهد."
        },
        {
            "idx": 1,
            "q": "آیا امکان خرید اقساطی خودرو وجود دارد؟",
            "a": "بله، با همکاری بانک‌های معتبر، شرایط خرید اقساطی فراهم است."
        },
        {
            "idx": 2,
            "q": "آیا خودروها قبل از فروش کارشناسی می‌شوند؟",
            "a": "بله، تمام خودروها توسط ۳ کارشناس فنی بررسی می‌شوند."
        },
        {
            "idx": 3,
            "q": "گارانتی خودروها چگونه است؟",
            "a": "تمام خودروهای گالری علی دارای گارانتی طلایی ۳ ساله هستند."
        },
        {
            "idx": 4,
            "q": "آیا امکان تست درایو قبل از خرید وجود دارد؟",
            "a": "بله، تست درایو رایگان برای تمام خودروها امکان‌پذیر است."
        },
        {
            "idx": 5,
            "q": "مدت زمان تحویل خودرو چقدر است؟",
            "a": "پس از نهایی شدن قرارداد، خودرو ظرف ۲۴ ساعت تحویل داده می‌شود."
        },
        {
            "idx": 6,
            "q": "آیا خودروهای وارداتی دارید؟",
            "a": "بله، خودروهای لوکس را از اروپا و دبی وارد می‌کنیم."
        },
        {
            "idx": 7,
            "q": "هزینه مشاوره چقدر است؟",
            "a": "مشاوره تخصصی خرید خودرو کاملاً رایگان است."
        },
        {
            "idx": 8,
            "q": "آیا امکان فروش خودروی من در گالری علی وجود دارد؟",
            "a": "بله، خودروی شما را با بالاترین قیمت نقدی خریداری می‌کنیم."
        },
        {
            "idx": 9,
            "q": "آیا بیمه بدنه ارائه می‌دهید؟",
            "a": "بله، بیمه بدنه ویژه با پوشش کامل و تخفیف ۳۵ درصد."
        },
        {
            "idx": 10,
            "q": "آیا خدمات پس از فروش دارید؟",
            "a": "بله، شامل تعمیرات تخصصی و تامین قطعات اورجینال."
        },
        {
            "idx": 11,
            "q": "چگونه می‌توانم با کارشناس صحبت کنم؟",
            "a": "از طریق بخش تماس با ما یا شماره ۰۲۱-۲۲۳۳۶۶۸۸."
        }
    ]

    readonly property var visibleFaqs: {
        var query = root.searchText.trim().toLowerCase();
        if (query.length === 0) {
            return root.faqItems;
        }
        var result = [];
        for (var i = 0; i < root.faqItems.length; ++i) {
            var item = root.faqItems[i];
            if (item.q.toLowerCase().indexOf(query) !== -1 || item.a.toLowerCase().indexOf(query) !== -1) {
                result.push(item);
            }
        }
        return result;
    }

    function toPersianDigits(value) {
        var str = String(value);
        var map = ["۰", "۱", "۲", "۳", "۴", "۵", "۶", "۷", "۸", "۹"];
        var out = "";
        for (var i = 0; i < str.length; ++i) {
            var code = str.charCodeAt(i);
            if (code >= 48 && code <= 57) {
                out += map[code - 48];
            } else {
                out += str.charAt(i);
            }
        }
        return out;
    }

    function toggleItem(index) {
        root.expandedIndex = root.expandedIndex === index ? -1 : index;
    }

    JooyaFlickable {
        id: flick
        anchors.fill: parent
        contentHeight: content.implicitHeight + 28

        ColumnLayout {
            id: content
            width: root.pageWidth
            anchors.top: parent.top
            anchors.topMargin: 14
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 14

            // ==================== HERO ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: heroLayout.implicitHeight + 44
                radius: 26
                clip: true
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#0b0c12" }
                    GradientStop { position: 0.55; color: "#12101a" }
                    GradientStop { position: 1.0; color: "#1b0d10" }
                }

                Rectangle {
                    width: 250
                    height: width
                    radius: width / 2
                    color: Qt.rgba(0.89, 0.10, 0.16, 0.26)
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.rightMargin: -80
                    anchors.topMargin: -110
                }
                Rectangle {
                    width: 170
                    height: width
                    radius: width / 2
                    color: Qt.rgba(1.0, 0.84, 0.26, 0.08)
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: -55
                    anchors.bottomMargin: -75
                }

                ColumnLayout {
                    id: heroLayout
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 22
                    anchors.rightMargin: 22
                    anchors.topMargin: 22
                    spacing: 10

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 34
                            implicitHeight: 34
                            radius: 10
                            color: Qt.rgba(0.89, 0.10, 0.16, 0.30)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.14)

                            Text {
                                anchors.centerIn: parent
                                text: "؟"
                                color: "#ffd9dc"
                                font.family: flYekan.name
                                font.pixelSize: 20
                                font.bold: true
                            }
                        }

                        Text {
                            text: "مرکز راهنمایی"
                            color: "#ff8a95"
                            font.family: flYekan.name
                            font.pixelSize: 13
                            font.bold: true
                        }

                        Item { Layout.fillWidth: true }

                        Rectangle {
                            implicitWidth: countChip.implicitWidth + 20
                            implicitHeight: 28
                            radius: 14
                            color: Qt.rgba(1, 1, 1, 0.08)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.16)

                            Text {
                                id: countChip
                                anchors.centerIn: parent
                                text: root.toPersianDigits(root.faqItems.length) + " پرسش"
                                color: "#ffffff"
                                font.family: flYekan.name
                                font.pixelSize: 11
                                font.bold: true
                            }
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "پرسش‌های پرتکرار"
                        color: "#ffffff"
                        font.family: flIranSanse.name
                        font.pixelSize: 27
                        font.bold: true
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "پاسخ سوالات رایج شما درباره خرید، فروش، کارشناسی و خدمات گالری علی"
                        color: Qt.rgba(1, 1, 1, 0.78)
                        font.family: flYekan.name
                        font.pixelSize: 13
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }

            // ==================== SEARCH ====================
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 52

                TextField {
                    id: searchField
                    anchors.fill: parent
                    rightPadding: 46
                    leftPadding: clearButton.visible ? 48 : 16
                    placeholderText: "جستجو در پرسش‌ها..."
                    placeholderTextColor: Qt.rgba(root.textMuted.r, root.textMuted.g, root.textMuted.b, 0.75)
                    color: root.textMain
                    selectionColor: root.accent
                    selectedTextColor: "#ffffff"
                    selectByMouse: true
                    font.family: flYekan.name
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignRight
                    background: Rectangle {
                        radius: 16
                        color: root.cardBg
                        border.width: 1
                        border.color: searchField.activeFocus ? root.accent : root.cardBorder
                        Behavior on border.color { ColorAnimation { duration: 120 } }
                    }
                    onTextChanged: root.searchText = text
                }

                IconImage {
                    width: 20
                    height: 20
                    anchors.right: parent.right
                    anchors.rightMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    source: "../images/magnify.png"
                    color: root.textMuted
                }

                ToolButton {
                    id: clearButton
                    visible: searchField.text.length > 0
                    width: 44
                    height: 44
                    anchors.left: parent.left
                    anchors.leftMargin: 4
                    anchors.verticalCenter: parent.verticalCenter
                    background: Item {}
                    contentItem: IconImage {
                        width: 16
                        height: 16
                        anchors.centerIn: parent
                        source: "../images/window-close.png"
                        color: root.textMuted
                    }
                    onClicked: searchField.clear()
                }
            }

            // ==================== FAQ LIST ====================
            Flow {
                id: faqFlow
                Layout.fillWidth: true
                Layout.preferredHeight: implicitHeight
                spacing: 12
                layoutDirection: Qt.RightToLeft

                readonly property int columns: width >= 720 ? 2 : 1
                readonly property real cardWidth: columns > 1 ? (width - spacing) / 2 : width

                Repeater {
                    model: root.visibleFaqs

                    Rectangle {
                        id: faqCard
                        width: faqFlow.cardWidth
                        height: cardColumn.implicitHeight + 24
                        radius: 18
                        color: root.cardBg
                        border.width: 1
                        border.color: faqCard.expanded
                                      ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.65)
                                      : (cardMouse.containsMouse
                                         ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.28)
                                         : root.cardBorder)
                        clip: true

                        property bool expanded: root.expandedIndex === modelData.idx

                        Behavior on color { ColorAnimation { duration: 140 } }

                        // right accent stripe (RTL start side)
                        Rectangle {
                            width: 4
                            radius: 2
                            color: root.accent
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.topMargin: 16
                            anchors.bottomMargin: 16
                            opacity: faqCard.expanded ? 1 : 0
                            Behavior on opacity { NumberAnimation { duration: 140 } }
                        }

                        ColumnLayout {
                            id: cardColumn
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 16
                            anchors.rightMargin: 16
                            anchors.topMargin: 12
                            spacing: 0

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 10
                                layoutDirection: Qt.RightToLeft

                                Rectangle {
                                    implicitWidth: 34
                                    implicitHeight: 34
                                    radius: 10
                                    color: faqCard.expanded
                                           ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.14)
                                           : (MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.06) : Qt.rgba(15, 23, 42, 0.05))
                                    border.width: 1
                                    border.color: faqCard.expanded
                                                  ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.35)
                                                  : root.cardBorder

                                    Text {
                                        anchors.centerIn: parent
                                        text: root.toPersianDigits(modelData.idx + 1)
                                        color: faqCard.expanded ? root.accent : root.textMuted
                                        font.family: flYekan.name
                                        font.pixelSize: 12
                                        font.bold: true
                                    }
                                }

                                Text {
                                    Layout.fillWidth: true
                                    text: modelData.q
                                    color: root.textMain
                                    font.family: flYekan.name
                                    font.pixelSize: 14
                                    font.bold: true
                                    wrapMode: Text.Wrap
                                    horizontalAlignment: Text.AlignRight
                                    Layout.alignment: Qt.AlignVCenter
                                }

                                Rectangle {
                                    implicitWidth: 30
                                    implicitHeight: 30
                                    radius: 15
                                    color: faqCard.expanded ? root.accent : "transparent"
                                    border.width: faqCard.expanded ? 0 : 1
                                    border.color: root.cardBorder

                                    Text {
                                        anchors.centerIn: parent
                                        text: "▾"
                                        color: faqCard.expanded ? "#ffffff" : root.textMuted
                                        font.pixelSize: 15
                                        rotation: faqCard.expanded ? 180 : 0
                                        Behavior on rotation {
                                            NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
                                        }
                                    }
                                }
                            }

                            Item {
                                id: answerClip
                                Layout.fillWidth: true
                                Layout.preferredHeight: implicitHeight
                                implicitHeight: faqCard.expanded ? answerColumn.implicitHeight + 16 : 0
                                clip: true
                                Behavior on implicitHeight {
                                    NumberAnimation { duration: 220; easing.type: Easing.OutCubic }
                                }

                                ColumnLayout {
                                    id: answerColumn
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    spacing: 8

                                    Rectangle {
                                        Layout.fillWidth: true
                                        implicitHeight: 1
                                        color: root.cardBorder
                                    }

                                    Text {
                                        Layout.fillWidth: true
                                        Layout.topMargin: 2
                                        text: modelData.a
                                        color: root.textMuted
                                        font.family: flYekan.name
                                        font.pixelSize: 13
                                        wrapMode: Text.Wrap
                                        horizontalAlignment: Text.AlignRight
                                    }
                                }
                            }
                        }

                        MouseArea {
                            id: cardMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.toggleItem(modelData.idx)
                        }
                    }
                }
            }

            // ==================== EMPTY STATE ====================
            Rectangle {
                visible: root.visibleFaqs.length === 0
                Layout.fillWidth: true
                implicitHeight: emptyColumn.implicitHeight + 40
                radius: 18
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: emptyColumn
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 20
                    anchors.rightMargin: 20
                    anchors.topMargin: 20
                    spacing: 6

                    Text {
                        Layout.fillWidth: true
                        text: "؟"
                        color: root.accent
                        font.family: flYekan.name
                        font.pixelSize: 30
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "پرسشی با این عبارت پیدا نشد"
                        color: root.textMain
                        font.family: flYekan.name
                        font.pixelSize: 15
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "عبارت دیگری را جستجو کنید یا با کارشناسان ما تماس بگیرید."
                        color: root.textMuted
                        font.family: flYekan.name
                        font.pixelSize: 12
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignHCenter
                    }
                }
            }

            // ==================== SUPPORT CARD ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: supportColumn.implicitHeight + 32
                radius: 20
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: supportColumn
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 18
                    anchors.rightMargin: 18
                    anchors.topMargin: 16
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 44
                            implicitHeight: 44
                            radius: 14
                            color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.12)

                            IconImage {
                                width: 22
                                height: 22
                                anchors.centerIn: parent
                                source: "../images/phone.png"
                                color: root.accent
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 3

                            Text {
                                Layout.fillWidth: true
                                text: "پاسخ سوال خود را پیدا نکردید؟"
                                color: root.textMain
                                font.family: flYekan.name
                                font.pixelSize: 14
                                font.bold: true
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "کارشناسان گالری علی آماده پاسخگویی هستند: ۰۲۱-۲۲۳۳۶۶۸۸"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    Button {
                        id: btnCall
                        Layout.fillWidth: true
                        Layout.preferredHeight: 46
                        hoverEnabled: true
                        scale: down ? 0.98 : 1.0
                        Behavior on scale { NumberAnimation { duration: 90 } }

                        background: Rectangle {
                            radius: 14
                            color: btnCall.hovered
                                   ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.14)
                                   : "transparent"
                            border.width: 1
                            border.color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.55)
                            Behavior on color { ColorAnimation { duration: 120 } }
                        }

                        contentItem: Item {
                            implicitHeight: 22
                            Row {
                                anchors.centerIn: parent
                                spacing: 8
                                layoutDirection: Qt.RightToLeft

                                IconImage {
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: 18
                                    height: 18
                                    source: "../images/phone.png"
                                    color: root.accent
                                }

                                Text {
                                    anchors.verticalCenter: parent.verticalCenter
                                    text: "تماس با پشتیبانی"
                                    color: root.accent
                                    font.family: flYekan.name
                                    font.pixelSize: 14
                                    font.bold: true
                                }
                            }
                        }

                        onClicked: Qt.openUrlExternally("tel:+982122336688")
                    }
                }
            }

            Item { Layout.preferredHeight: 4 }
        }
    }
}
