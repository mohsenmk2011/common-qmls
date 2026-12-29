import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import QtQuick.Layouts
import "../items"
import Jooya

Page {
    id: root
    objectName: "SharePage"

    readonly property color accent: "#e31b2a"
    readonly property color accentLight: "#ff3b4a"
    readonly property color gold: "#f5c542"
    readonly property color goldText: MaterialStyle.isDark ? "#f5c542" : "#b07a00"
    readonly property color cardBg: MaterialStyle.isDark ? "#15161d" : "#ffffff"
    readonly property color softBg: MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.04) : Qt.rgba(15, 23, 42, 0.035)
    readonly property color cardBorder: MaterialStyle.isDark ? Qt.rgba(1, 1, 1, 0.09) : Qt.rgba(15, 23, 42, 0.08)
    readonly property color textMain: MaterialStyle.isDark ? "#f7f7fb" : "#1a1f2e"
    readonly property color textMuted: MaterialStyle.isDark ? "#a7acb9" : "#5f6775"
    readonly property real pageWidth: Math.min(root.width, 760) - 24

    property bool linkIsReady: false
    property string currentUserReferralLink: ""
    property int clicksCount: 0
    property int signedUpsCount: 0

    readonly property var stepsModel: [
        {
            "num": "۱",
            "title": "لینک خود را دریافت کنید",
            "desc": "با یک کلیک، لینک اختصاصی معرفی شما ساخته می‌شود."
        },
        {
            "num": "۲",
            "title": "با دوستانتان به اشتراک بگذارید",
            "desc": "لینک را در شبکه‌های اجتماعی یا پیام‌رسان‌ها ارسال کنید."
        },
        {
            "num": "۳",
            "title": "از مزایای ویژه بهره‌مند شوید",
            "desc": "به ازای ثبت‌نام هر دوست، از تخفیف و مزایای ویژه برخوردار شوید."
        }
    ]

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

    function shareMessage() {
        return "سلام! اپلیکیشن «" + CurrentApplication.name + "» را به شما معرفی می‌کنم. با استفاده از لینک اختصاصی زیر ثبت‌نام کنید: " + currentUserReferralLink;
    }

    function startSharing() {
        if (linkIsReady) {
            if (Qt.platform.os === "windows" || Qt.platform.os === "linux") {
                rectCopyClipboard.isVisible = true;
            } else {
                shareManager.share(shareMessage());
            }
        } else {
            user.getReferralCode();
        }
    }

    function copyShareLink() {
        shareManager.share(shareMessage());
        if (Qt.platform.os === "windows" || Qt.platform.os === "linux") {
            hiddenClipboard.text = shareMessage();
            hiddenClipboard.selectAll();
            hiddenClipboard.copy();
        }
        rectCopyClipboard.isVisible = false;
        MessageBoard.content = "لینک اشتراک کپی شد";
    }

    AppPagesManager {
        id: pm
    }

    Component.onCompleted: {
        pm.mainWindow.to;
        backShortcut.enabled = false;
        user.getReferralCode();
    }

    Component.onDestruction: {
        backShortcut.enabled = true;
    }

    Shortcut {
        id: backShortcutSharePage
        sequences: ["Esc", "Back"]
        onActivated: {
            console.log("Back Shortcut In Share Page")
            if (rectCopyClipboard.isVisible) {
                rectCopyClipboard.isVisible = false;
            } else if (sv.depth > 1) {
                sv.pop();
            } else if (drawer.visible) {
                drawer.close();
            } else {
                exitDialog.open();
            }
        }
    }

    User {
        id: user
        onReferralInfoIsReady: (referralLink, clicks, signedUps) => {
            root.linkIsReady = true;
            root.currentUserReferralLink = referralLink;
            root.clicksCount = Number(clicks) || 0;
            root.signedUpsCount = Number(signedUps) || 0;
            console.log("referral link => " + referralLink);
            console.log("clicks => " + clicks);
            console.log("signedUps => " + signedUps);
        }
        onIsProcessingChanged: (isProcessing) => {
            progressIndicator.visible = isProcessing;
        }
    }

    ShareManager {
        id: shareManager
    }

    TextEdit {
        id: hiddenClipboard
        visible: false
        width: 1
        height: 1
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
                    spacing: 11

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

                                Rectangle {
                                    implicitWidth: 6
                                    implicitHeight: 6
                                    radius: 3
                                    color: root.gold
                                }
                                Text {
                                    text: "معرفی به دوستان"
                                    color: "#ffe08a"
                                    font.family: flYekan.name
                                    font.pixelSize: 11
                                    font.bold: true
                                }
                            }
                        }

                        Item { Layout.fillWidth: true }

                        Rectangle {
                            implicitWidth: 38
                            implicitHeight: 38
                            radius: 12
                            color: Qt.rgba(0.89, 0.10, 0.16, 0.32)
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.16)

                            IconImage {
                                width: 19
                                height: 19
                                anchors.centerIn: parent
                                source: "../images/share-variant.png"
                                color: "#ffd9dc"
                            }
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "دوستان خود را معرفی کنید"
                        color: "#ffffff"
                        font.family: flIranSanse.name
                        font.pixelSize: 25
                        font.bold: true
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "با ارسال لینک اختصاصی خود، دوستانتان را به " + CurrentApplication.name + " دعوت کنید و از تخفیف و مزایای ویژه بهره‌مند شوید."
                        color: Qt.rgba(1, 1, 1, 0.78)
                        font.family: flYekan.name
                        font.pixelSize: 13
                        lineHeight: 1.6
                        wrapMode: Text.Wrap
                        horizontalAlignment: Text.AlignRight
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
                                text: "لینک اختصاصی"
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
                                text: "تخفیف ویژه"
                                color: "#ffffff"
                                font.family: flYekan.name
                                font.pixelSize: 11
                            }
                        }
                    }
                }
            }

            // ==================== STATS ====================
            RowLayout {
                Layout.fillWidth: true
                spacing: 10
                layoutDirection: Qt.RightToLeft

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: clicksCol.implicitHeight + 28
                    radius: 18
                    color: root.cardBg
                    border.width: 1
                    border.color: root.cardBorder

                    ColumnLayout {
                        id: clicksCol
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.leftMargin: 14
                        anchors.rightMargin: 14
                        anchors.topMargin: 13
                        spacing: 4

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 6
                            layoutDirection: Qt.RightToLeft

                            Rectangle {
                                implicitWidth: 7
                                implicitHeight: 7
                                radius: 3.5
                                color: root.accent
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "تعداد کلیک‌ها"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                horizontalAlignment: Text.AlignRight
                            }
                        }

                        Text {
                            Layout.fillWidth: true
                            text: root.toPersianDigits(root.clicksCount)
                            color: root.accent
                            font.family: flIranSanse.name
                            font.pixelSize: 23
                            font.bold: true
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: signupsCol.implicitHeight + 28
                    radius: 18
                    color: root.cardBg
                    border.width: 1
                    border.color: root.cardBorder

                    ColumnLayout {
                        id: signupsCol
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.top: parent.top
                        anchors.leftMargin: 14
                        anchors.rightMargin: 14
                        anchors.topMargin: 13
                        spacing: 4

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 6
                            layoutDirection: Qt.RightToLeft

                            Rectangle {
                                implicitWidth: 7
                                implicitHeight: 7
                                radius: 3.5
                                color: root.goldText
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "ثبت‌نام موفق"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                horizontalAlignment: Text.AlignRight
                            }
                        }

                        Text {
                            Layout.fillWidth: true
                            text: root.toPersianDigits(root.signedUpsCount)
                            color: root.goldText
                            font.family: flIranSanse.name
                            font.pixelSize: 23
                            font.bold: true
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }
            }

            // ==================== REFERRAL LINK CARD ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: linkCol.implicitHeight + 36
                radius: 22
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: linkCol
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
                                source: "../images/share-variant.png"
                                color: root.accent
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                Layout.fillWidth: true
                                text: "لینک اختصاصی شما"
                                color: root.textMain
                                font.family: flIranSanse.name
                                font.pixelSize: 17
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: root.linkIsReady ? "لینک شما آماده اشتراک‌گذاری است" : "برای دریافت لینک روی دکمه زیر بزنید"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: linkPreviewRow.implicitHeight + 26
                        radius: 14
                        color: root.softBg
                        border.width: 1
                        border.color: root.linkIsReady
                                      ? Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.45)
                                      : root.cardBorder

                        RowLayout {
                            id: linkPreviewRow
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.leftMargin: 14
                            anchors.rightMargin: 14
                            anchors.topMargin: 12
                            spacing: 8
                            layoutDirection: Qt.RightToLeft

                            Rectangle {
                                implicitWidth: 8
                                implicitHeight: 8
                                radius: 4
                                color: root.linkIsReady ? "#2ecc71" : root.textMuted
                            }

                            Text {
                                Layout.fillWidth: true
                                text: root.linkIsReady
                                      ? root.currentUserReferralLink
                                      : "لینک معرفی شما پس از دریافت، در اینجا نمایش داده می‌شود."
                                color: root.linkIsReady ? root.textMain : root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 12
                                wrapMode: Text.WrapAnywhere
                                horizontalAlignment: Text.AlignRight
                                maximumLineCount: 2
                                elide: Text.ElideMiddle
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        layoutDirection: Qt.RightToLeft

                        BusyIndicator {
                            id: progressIndicator
                            visible: false
                            running: visible
                            Layout.preferredWidth: 22
                            Layout.preferredHeight: 22
                            Material.accent: root.accent
                        }

                        Text {
                            Layout.fillWidth: true
                            text: user.isProcessing
                                  ? "در حال دریافت لینک اختصاصی..."
                                  : (root.linkIsReady
                                     ? "لینک اختصاصی شما آماده است."
                                     : "هنوز لینک اختصاصی دریافت نشده است.")
                            color: root.textMuted
                            font.family: flYekan.name
                            font.pixelSize: 11
                            wrapMode: Text.Wrap
                            horizontalAlignment: Text.AlignRight
                        }
                    }

                    Button {
                        id: btnPresent
                        Layout.fillWidth: true
                        Layout.preferredHeight: 52
                        enabled: !user.isProcessing
                        hoverEnabled: true
                        scale: down ? 0.985 : 1.0
                        opacity: enabled ? 1.0 : 0.65
                        Behavior on scale { NumberAnimation { duration: 90 } }
                        Behavior on opacity { NumberAnimation { duration: 120 } }

                        background: Rectangle {
                            radius: 16
                            gradient: Gradient {
                                orientation: Gradient.Horizontal
                                GradientStop { position: 0.0; color: "#ff3b4a" }
                                GradientStop { position: 1.0; color: "#e31b2a" }
                            }
                            border.width: 1
                            border.color: Qt.rgba(1, 1, 1, 0.16)
                        }

                        contentItem: Item {
                            implicitHeight: 24

                            Row {
                                anchors.centerIn: parent
                                spacing: 9
                                layoutDirection: Qt.RightToLeft

                                IconImage {
                                    width: 19
                                    height: 19
                                    anchors.verticalCenter: parent.verticalCenter
                                    source: "../images/share-variant.png"
                                    color: "#ffffff"
                                }

                                Text {
                                    anchors.verticalCenter: parent.verticalCenter
                                    text: root.linkIsReady ? "اشتراک‌گذاری با دوستان" : "دریافت لینک معرفی"
                                    color: "#ffffff"
                                    font.family: flYekan.name
                                    font.pixelSize: 15
                                    font.bold: true
                                }
                            }
                        }

                        onClicked: root.startSharing()
                    }
                }
            }

            // ==================== HOW IT WORKS ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: stepsCol.implicitHeight + 36
                radius: 22
                color: root.cardBg
                border.width: 1
                border.color: root.cardBorder

                ColumnLayout {
                    id: stepsCol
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
                                text: "چطور کار می‌کند؟"
                                color: root.textMain
                                font.family: flIranSanse.name
                                font.pixelSize: 18
                                font.bold: true
                                horizontalAlignment: Text.AlignRight
                            }

                            Text {
                                Layout.fillWidth: true
                                text: "در سه قدم ساده از مزایای معرفی بهره‌مند شوید"
                                color: root.textMuted
                                font.family: flYekan.name
                                font.pixelSize: 11
                                wrapMode: Text.Wrap
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }

                    Repeater {
                        model: root.stepsModel

                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: stepRow.implicitHeight + 24
                            radius: 15
                            color: root.softBg
                            border.width: 1
                            border.color: root.cardBorder

                            RowLayout {
                                id: stepRow
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.leftMargin: 14
                                anchors.rightMargin: 14
                                anchors.topMargin: 12
                                spacing: 12
                                layoutDirection: Qt.RightToLeft

                                Rectangle {
                                    implicitWidth: 32
                                    implicitHeight: 32
                                    radius: 10
                                    color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.12)
                                    border.width: 1
                                    border.color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.25)

                                    Text {
                                        anchors.centerIn: parent
                                        text: modelData.num
                                        color: root.accent
                                        font.family: flYekan.name
                                        font.pixelSize: 13
                                        font.bold: true
                                    }
                                }

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 3

                                    Text {
                                        Layout.fillWidth: true
                                        text: modelData.title
                                        color: root.textMain
                                        font.family: flYekan.name
                                        font.pixelSize: 13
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

            Item { Layout.preferredHeight: 2 }
        }
    }

    // ==================== BOTTOM SHEET ====================
    Rectangle {
        id: dimOverlay
        anchors.fill: parent
        z: 8
        color: Qt.rgba(0, 0, 0, 0.55)
        visible: opacity > 0
        opacity: rectCopyClipboard.isVisible ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 160 } }

        MouseArea {
            anchors.fill: parent
            onClicked: rectCopyClipboard.isVisible = false
        }
    }

    Rectangle {
        id: rectCopyClipboard
        z: 9
        property bool isVisible: false
        width: Math.min(parent.width, 760)
        height: isVisible ? Math.min(parent.height * 0.72, 430) : 0
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        visible: height > 0.5
        enabled: isVisible
        radius: 24
        clip: true
        color: root.cardBg
        border.width: 1
        border.color: root.cardBorder

        Behavior on height {
            NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton
            onPressed: (mouse) => mouse.accepted = true
        }

        // top accent line
        Rectangle {
            width: 64
            height: 4
            radius: 2
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.accent
            opacity: 0.85
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.leftMargin: 18
            anchors.rightMargin: 18
            anchors.topMargin: 22
            anchors.bottomMargin: 18
            spacing: 11

            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                layoutDirection: Qt.RightToLeft

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Text {
                        Layout.fillWidth: true
                        text: "لینک اشتراک‌گذاری شما"
                        color: root.textMain
                        font.family: flIranSanse.name
                        font.pixelSize: 17
                        font.bold: true
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "این لینک را برای دوستانتان ارسال کنید"
                        color: root.textMuted
                        font.family: flYekan.name
                        font.pixelSize: 11
                        horizontalAlignment: Text.AlignRight
                    }
                }

                RoundButton {
                    id: btnClosePaneCC
                    implicitWidth: 36
                    implicitHeight: 36
                    padding: 0
                    background: Rectangle {
                        radius: 18
                        color: root.softBg
                        border.width: 1
                        border.color: root.cardBorder
                    }
                    contentItem: IconImage {
                        width: 15
                        height: 15
                        anchors.centerIn: parent
                        source: "../images/window-close.png"
                        color: root.textMuted
                    }
                    onClicked: rectCopyClipboard.isVisible = false
                }
            }

            Text {
                id: txtShareTextMessage
                Layout.fillWidth: true
                text: "لینک اختصاصی خود را برای دوستانتان ارسال کنید تا با ثبت‌نام آن‌ها از تخفیف و مزایای ویژه بهره‌مند شوید."
                color: root.textMuted
                font.family: flYekan.name
                font.pixelSize: 12
                lineHeight: 1.6
                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignRight
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: linkBoxCol.implicitHeight + 26
                radius: 14
                color: root.softBg
                border.width: 1
                border.color: Qt.rgba(root.accent.r, root.accent.g, root.accent.b, 0.45)

                ColumnLayout {
                    id: linkBoxCol
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.leftMargin: 14
                    anchors.rightMargin: 14
                    anchors.topMargin: 12
                    spacing: 5

                    Text {
                        Layout.fillWidth: true
                        text: "لینک اختصاصی شما"
                        color: root.textMuted
                        font.family: flYekan.name
                        font.pixelSize: 10
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        id: txtLink2
                        Layout.fillWidth: true
                        text: root.currentUserReferralLink
                        color: root.textMain
                        font.family: flYekan.name
                        font.pixelSize: 12
                        wrapMode: Text.WrapAnywhere
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }

            Item { Layout.fillHeight: true }

            Button {
                id: btnCopyShareLink
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                hoverEnabled: true
                scale: down ? 0.985 : 1.0
                Behavior on scale { NumberAnimation { duration: 90 } }

                background: Rectangle {
                    radius: 15
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: "#ff3b4a" }
                        GradientStop { position: 1.0; color: "#e31b2a" }
                    }
                    border.width: 1
                    border.color: Qt.rgba(1, 1, 1, 0.16)
                }

                contentItem: Item {
                    implicitHeight: 24

                    Row {
                        anchors.centerIn: parent
                        spacing: 9
                        layoutDirection: Qt.RightToLeft

                        IconImage {
                            width: 18
                            height: 18
                            anchors.verticalCenter: parent.verticalCenter
                            source: "../images/share-variant.png"
                            color: "#ffffff"
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: "کپی کردن لینک اشتراک"
                            color: "#ffffff"
                            font.family: flYekan.name
                            font.pixelSize: 14
                            font.bold: true
                        }
                    }
                }

                onClicked: root.copyShareLink()
            }
        }
    }
}
