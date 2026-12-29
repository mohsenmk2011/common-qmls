import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import QtQuick.Layouts
import "../items"
import Jooya

Page {
    id: root
    objectName: "AboutUsPage"

    readonly property color accent: "#e31b2a"
    readonly property color accentLight: "#ff3b4a"
    readonly property color gold: "#f5c542"
    readonly property color cardBg: MaterialStyle.isDark ? "#15161d" : "#ffffff"
    readonly property color softBg: MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.04) : Qt.rgba(15, 23, 42, 0.035)
    readonly property color cardBorder: MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.09) : Qt.rgba(15, 23, 42, 0.08)
    readonly property color textMain: MaterialStyle.isDark ? "#f7f7fb" : "#1a1f2e"
    readonly property color textMuted: MaterialStyle.isDark ? "#a7acb9" : "#5f6775"
    readonly property real pageWidth: Math.min(root.width, 860) - 24

    readonly property var statsModel: [
        { "value": "۱۴+", "label": "سال تجربه" },
        { "value": "۳,۸۰۰+", "label": "خودرو فروخته شده" },
        { "value": "۹,۲۰۰+", "label": "مشتری راضی" },
        { "value": "۵۲+", "label": "برند جهانی" }
    ]

    readonly property var storyModel: [
        {
            "title": "تاریخچه",
            "body": "نمایشگاه خودروی گالری علی در سال ۱۳۸۹ با هدف ایجاد تحول در صنعت خودروهای لوکس ایران تأسیس شد. از آن زمان تاکنون، بیش از ۳,۸۰۰ خودروی لوکس به مشتریان عزیز تحویل داده شده است."
        },
        {
            "title": "چرا گالری علی؟",
            "body": "تضمین اصالت، کارکرد واقعی و سلامت کامل فنی برای تمام خودروها. هر خودرو توسط ۳ کارشناس مجزا بررسی می‌شود و کارت سلامت ۱۰۰ نقطه صادر می‌گردد."
        },
        {
            "title": "چشم‌انداز",
            "body": "تبدیل شدن به اولین و معتبرترین برند در صنعت خودروهای لوکس خاورمیانه تا سال ۱۴۰۸."
        }
    ]

    readonly property var featuresModel: [
        {
            "num": "۰۱",
            "title": "تضمین اصالت ۱۰۰٪",
            "desc": "کارشناسی ۱۰۰ نقطه‌ای توسط ۳ کارشناس مجزا برای هر خودرو"
        },
        {
            "num": "۰۲",
            "title": "گارانتی طلایی ۳ ساله",
            "desc": "پوشش کامل سلامت فنی و خدمات پس از فروش تخصصی"
        },
        {
            "num": "۰۳",
            "title": "مشاوره تخصصی رایگان",
            "desc": "پاسخگویی ۲۴ ساعته کارشناسان حتی در ایام تعطیل"
        },
        {
            "num": "۰۴",
            "title": "شرایط خرید ویژه",
            "desc": "امکان خرید اقساطی و فروش خودرو با بالاترین قیمت نقدی"
        }
    ]

    ApplicationVersionInfo {
        id: versionInfo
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
                    width: 260
                    height: width
                    radius: width / 2
                    color: Qt.rgba(0.89, 0.10, 0.16, 0.26)
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.rightMargin: -90
                    anchors.topMargin: -120
                }
                Rectangle {
                    width: 190
                    height: width
                    radius: width / 2
                    color: Qt.rgba(1.0, 0.84, 0.26, 0.08)
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: -70
                    anchors.bottomMargin: -95
                }

                ColumnLayout {
                    id: heroLayout
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 22
                    anchors.rightMargin: 22
                    anchors.topMargin: 22
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: badgeRow.implicitWidth + 22
                            implicitHeight: 28
                            radius: 14
                            color: Qt.rgba(1.0, 0.84, 0.26, 0.12)
                            border.width: 1
                            border.color: Qt.rgba(1.0, 0.84, 0.26, 0.30)

                            RowLayout {
                                id: badgeRow
                                anchors.centerIn: parent
                                spacing: 6
                                layoutDirection: Qt.RightToLeft

                                Text {
                                    text: "★"
                                    color: root.gold
                                    font.pixelSize: 11
                                }
                                Text {
                                    text: "نمایشگاه خودروهای لوکس"
                                    color: "#ffe08a"
                                    font.family: flYekan.name
                                    font.pixelSize: 11
                                    font.bold: true
                                }
                            }
                        }

                        Item { Layout.fillWidth: true }

                        Rectangle {
                            implicitWidth: versionRow.implicitWidth + 20
                            implicitHeight: 28
                            radius: 14
                            color: Qt.rgba(1, 1, 1, 0.08)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.16)

                            RowLayout {
                                id: versionRow
                                anchors.centerIn: parent
                                spacing: 5
                                layoutDirection: Qt.RightToLeft

                                Rectangle {
                                    implicitWidth: 6
                                    implicitHeight: 6
                                    radius: 3
                                    color: root.accentLight
                                }
                                Text {
                                    text: "نسخه " + versionInfo.versionName
                                    color: "#ffffff"
                                    font.family: flYekan.name
                                    font.pixelSize: 11
                                    font.bold: true
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.alignment: Qt.AlignHCenter
                        implicitWidth: 96
                        implicitHeight: 96
                        radius: 28
                        color: Qt.rgba(1, 1, 1, 0.06)
                        border.width: 1.5
                        border.color: Qt.rgba(1.0, 0.84, 0.26, 0.55)

                        Image {
                            anchors.centerIn: parent
                            width: 70
                            height: 70
                            source: "../../app/images/icon.png"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "گالری علی"
                        color: "#ffffff"
                        font.family: flIranSanse.name
                        font.pixelSize: 30
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "ALI GALLERY"
                        color: root.gold
                        font.family: flYekan.name
                        font.pixelSize: 11
                        font.letterSpacing: 3
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "مرجع تخصصی خرید و فروش خودروهای سوپراسپرت، لوکس، کلاسیک و الکتریکی؛ از سال ۱۳۸۹ تاکنون در کنار شما."
                        color: Qt.rgba(1, 1, 1, 0.78)
                        font.family: flYekan.name
                        font.pixelSize: 13
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignHCenter
                    }

                    Flow {
                        Layout.fillWidth: true
                        spacing: 8
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: chip1.implicitWidth + 22
                            implicitHeight: 28
                            radius: 14
                            color: Qt.rgba(1, 1, 1, 0.07)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.12)
                            Text {
                                id: chip1
                                anchors.centerIn: parent
                                text: "تضمین اصالت ۱۰۰٪"
                                color: "#ffffff"
                                font.family: flYekan.name
                                font.pixelSize: 11
                            }
                        }

                        Rectangle {
                            implicitWidth: chip2.implicitWidth + 22
                            implicitHeight: 28
                            radius: 14
                            color: Qt.rgba(1, 1, 1, 0.07)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.12)
                            Text {
                                id: chip2
                                anchors.centerIn: parent
                                text: "گارانتی طلایی ۳ ساله"
                                color: "#ffffff"
                                font.family: flYekan.name
                                font.pixelSize: 11
                            }
                        }
                    }
                }
            }

            // ==================== STATS ====================
            GridLayout {
                Layout.fillWidth: true
                columns: root.width >= 640 ? 4 : 2
                columnSpacing: 10
                rowSpacing: 10

                Repeater {
                    model: root.statsModel

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: statCol.implicitHeight + 30
                        radius: 18
                        color: root.cardBg
                        border.width: 1
                        border.color: root.cardBorder

                        ColumnLayout {
                            id: statCol
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14
                            anchors.topMargin: 14
                            spacing: 4

                            Text {
                                Layout.fillWidth: true
                                text: modelData.value
                                color: root.accent
                                font.family: flIranSanse.name
                                font.pixelSize: 22
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: modelData.label
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }
                }
            }

            // ==================== STORY ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: storyCol.implicitHeight + 36
                radius: 22
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: storyCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 18
                    anchors.rightMargin: 18
                    anchors.topMargin: 18
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 38
                            implicitHeight: 38
                            radius: 12
                            color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.12)

                            IconImage {
                                width: 20
                                height: 20
                                anchors.centerIn: parent
                                source: "../images/information.png"
                                color: root.accent
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                Layout.fillWidth: true
                                text: "درباره گالری علی"
                                color: root.textMain
                                font.family: flIranSanse.name
                                font.pixelSize: 18
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "۱۴ سال اعتماد، هزاران مشتری راضی"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    Repeater {
                        model: root.storyModel

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: storyItemCol.implicitHeight + 26
                            radius: 15
                            color: root.softBg
                            border.width: 1
                            border.color: root.cardBorder

                            Rectangle {
                                width: 4
                                radius: 2
                                color: root.accent
                                anchors.right: parent.right
                                anchors.rightMargin: 10
                                anchors.top: parent.top
                                anchors.topMargin: 14
                                anchors.bottom: parent.bottom
                                anchors.bottomMargin: 14
                                opacity: 0.85
                            }

                            ColumnLayout {
                                id: storyItemCol
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.leftMargin: 14
                                anchors.rightMargin: 22
                                anchors.topMargin: 13
                                spacing: 5

                                Text {
                                    Layout.fillWidth: true
                                    text: modelData.title
                                    color: root.accent
                                    font.family: flYekan.name
                                    font.pixelSize: 13
                                    font.bold: true
                                    horizontalAlignment: Text.AlignRight
                                }

                                Text {
                                    Layout.fillWidth: true
                                    text: modelData.body
                                    color: root.textMuted
                                    font.family: flYekan.name
                                    font.pixelSize: 12
                                    lineHeight: 1.7
                                    wrapMode: Text.Wrap
                                    horizontalAlignment: Text.AlignRight
                                }
                            }
                        }
                    }
                }
            }

            // ==================== FEATURES ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: featuresCol.implicitHeight + 36
                radius: 22
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: featuresCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 18
                    anchors.rightMargin: 18
                    anchors.topMargin: 18
                    spacing: 14

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 4
                            implicitHeight: 22
                            radius: 2
                            color: root.gold
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                Layout.fillWidth: true
                                text: "چرا گالری علی؟"
                                color: root.textMain
                                font.family: flIranSanse.name
                                font.pixelSize: 18
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "خدمات بی‌نظیر برای همراهی شما از لحظه خرید تا سال‌ها پس از آن"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: root.width >= 680 ? 4 : 2
                        columnSpacing: 10
                        rowSpacing: 10

                        Repeater {
                            model: root.featuresModel

                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: featureCol.implicitHeight + 26
                                radius: 16
                                color: root.softBg
                                border.width: 1
                                border.color: root.cardBorder

                                ColumnLayout {
                                    id: featureCol
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    anchors.topMargin: 13
                                    spacing: 7

                                    Rectangle {
                                        implicitWidth: 30
                                        implicitHeight: 30
                                        radius: 10
                                        color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.12)
                                        border.width: 1
                                        border.color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.25)

                                        Text {
                                            anchors.centerIn: parent
                                            text: modelData.num
                                            color: root.accent
                                            font.family: flYekan.name
                                            font.pixelSize: 11
                                            font.bold: true
                                        }
                                    }

                                    Text {
                                        Layout.fillWidth: true
                                        text: modelData.title
                                        color: root.textMain
                                        font.family: flYekan.name
                                        font.pixelSize: 12
                                        font.bold: true
                                        wrapMode: Text.Wrap
                                        horizontalAlignment: Text.AlignRight
                                    }

                                    Text {
                                        Layout.fillWidth: true
                                        text: modelData.desc
                                        color: root.textMuted
                                        font.family: flYekan.name
                                        font.pixelSize: 11
                                        lineHeight: 1.6
                                        wrapMode: Text.Wrap
                                        horizontalAlignment: Text.AlignRight
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // ==================== CONTACT ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: contactCol.implicitHeight + 36
                radius: 22
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: contactCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 18
                    anchors.rightMargin: 18
                    anchors.topMargin: 18
                    spacing: 10

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 4
                            implicitHeight: 22
                            radius: 2
                            color: root.accent
                        }

                        Text {
                            Layout.fillWidth: true
                            text: "تماس با گالری علی"
                            color: root.textMain
                            font.family: flIranSanse.name
                            font.pixelSize: 18
                            font.bold: true
                            horizontalAlignment: Text.AlignRight
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "همین امروز با ما تماس بگیرید و از مشاوره رایگان کارشناسان ما بهره‌مند شوید."
                        color: root.textMuted
                        font.family: flYekan.name
                        font.pixelSize: 12
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
                    }

                    // Phone
                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: phoneRow.implicitHeight + 22
                        radius: 14
                        color: root.softBg
                        border.width: 1
                        border.color: root.cardBorder

                        RowLayout {
                            id: phoneRow
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14
                            anchors.topMargin: 11
                            spacing: 8
                            layoutDirection: Qt.RightToLeft

                            Text {
                                text: "شماره تماس"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                            }

                            Item { Layout.fillWidth: true }

                            Text {
                                text: "۰۲۱-۲۲۳۳۶۶۸۸"
                                color: root.accent
                                font.family: flIranSanse.name
                                font.pixelSize: 14
                                font.bold: true
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: Qt.openUrlExternally("tel:+982122336688")
                        }
                    }

                    // Address
                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: addressRow.implicitHeight + 22
                        radius: 14
                        color: root.softBg
                        border.width: 1
                        border.color: root.cardBorder

                        RowLayout {
                            id: addressRow
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14
                            anchors.topMargin: 11
                            spacing: 10
                            layoutDirection: Qt.RightToLeft

                            Text {
                                text: "آدرس"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                Layout.alignment: Qt.AlignTop
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "تهران، خیابان ولیعصر، نرسیده به پارک وی، پلاک ۱۱۲"
                                color: root.textMain
                                font.family: flYekan.name
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    // Working hours
                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: hoursRow.implicitHeight + 22
                        radius: 14
                        color: root.softBg
                        border.width: 1
                        border.color: root.cardBorder

                        RowLayout {
                            id: hoursRow
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14
                            anchors.topMargin: 11
                            spacing: 10
                            layoutDirection: Qt.RightToLeft

                            Text {
                                text: "ساعات کاری"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "شنبه تا پنجشنبه: ۹ صبح تا ۸ شب"
                                color: root.textMain
                                font.family: flYekan.name
                                font.pixelSize: 12
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }
                }
            }

            // ==================== APP & CREDITS ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: creditCol.implicitHeight + 36
                radius: 22
                clip: true
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#0b0c12" }
                    GradientStop { position: 0.6; color: "#12101a" }
                    GradientStop { position: 1.0; color: "#1b0d10" }
                }

                Rectangle {
                    width: 190
                    height: width
                    radius: width / 2
                    color: Qt.rgba(0.89, 0.10, 0.16, 0.22)
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.leftMargin: -80
                    anchors.topMargin: -90
                }

                ColumnLayout {
                    id: creditCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 20
                    anchors.rightMargin: 20
                    anchors.topMargin: 20
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        layoutDirection: Qt.RightToLeft

                        Rectangle {
                            implicitWidth: 52
                            implicitHeight: 52
                            radius: 16
                            color: Qt.rgba(1, 1, 1, 0.06)
                            border.width: 1
                            border.color: Qt.rgba(1.0, 0.84, 0.26, 0.45)

                            Image {
                                anchors.centerIn: parent
                                width: 38
                                height: 38
                                source: "../../app/images/icon.png"
                                fillMode: Image.PreserveAspectFit
                                smooth: true
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 3

                            Text {
                                Layout.fillWidth: true
                                text: CurrentApplication.name
                                color: "#ffffff"
                                font.family: flIranSanse.name
                                font.pixelSize: 17
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "نسخه " + versionInfo.versionName
                                color: root.gold
                                font.family: flYekan.name
                                font.pixelSize: 11
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "اپلیکیشن رسمی گالری علی؛ همراه شما برای شرکت در قرعه‌کشی‌ها و اطلاع از جدیدترین پیشنهادها و خدمات ویژه."
                        color: Qt.rgba(1, 1, 1, 0.72)
                        font.family: flYekan.name
                        font.pixelSize: 12
                        lineHeight: 1.7
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 1
                        color: Qt.rgba(1, 1, 1, 0.10)
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        Text {
                            Layout.fillWidth: true
                            text: "طراحی و تولید در شرکت جویا افزار"
                            color: "#ffffff"
                            font.family: flYekan.name
                            font.pixelSize: 12
                            font.bold: true
                            horizontalAlignment: Text.AlignRight
                        }

                        Text {
                            Layout.fillWidth: true
                            text: "شماره ثبت ۲۷۴۵"
                            color: Qt.rgba(1, 1, 1, 0.60)
                            font.family: flYekan.name
                            font.pixelSize: 11
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                text: "© ۱۴۰۳ گالری علی — تمامی حقوق محفوظ است"
                color: root.textMuted
                font.family: flYekan.name
                font.pixelSize: 10
                horizontalAlignment: Text.AlignHCenter
            }

            Item { Layout.preferredHeight: 2 }
        }
    }
}
