import QtQuick
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import QtQuick.Layouts
import Jooya
import "../items"

JooyaDialog {
    id: mainForm
    x: 0
    y: 0
    width: mainWindow.width
    height: mainWindow.height
    padding: 0

    Material.roundedScale: Material.NotRounded
    Component.onCompleted: {
        console.log("============[ TimePicker.qml => Component.onCompleted ]=============== ")
        console.log("selectedHour => "+selectedHour)
        console.log("selectedMinute => "+selectedMinute)
        hoursTumbler.currentIndex = selectedHour;
        minutesTumbler.currentIndex = selectedMinute;
    }

    onVisibleChanged: {
        console.log("TimePicker onVisibleChanged "+ visible)
        backShortcutPersianDatePicker.enabled = visible
        backShortcut.enabled = !visible;
    }

    Shortcut {
        id:backShortcutPersianDatePicker
        context: Qt.WindowShortcut
        enabled: true
        sequences: ["Esc", "Back"]

        onActivated: {
            console.log("Back Shortcut In PersianDateTimePicker")
            close();
        }
    }
    font{
        family: flYekan.name
        pixelSize: 18
        bold: true
    }
    Material.elevation: 2

    //============================[ PersianDatePickerDialog  Propertes ]=============================
    property int selectedHour: 0
    property int selectedMinute: 0
    signal timeSelected(int hour,int minute);

    function formatText(count, modelData) {
        return modelData.toString().length < 2 ? "0" + modelData : modelData;
    }
    //================================================[ main column ]==================================


    contentItem: ColumnLayout{
        id:clm
        LayoutMirroring.enabled: true
        LayoutMirroring.childrenInherit: true
        anchors.fill: parent
        Pane{
            id:paneAlarm
            visible: ApplicationAlarmSettings.hasAlarm
            Material.elevation: 1
            Material.background: MaterialStyle.primary100
            Layout.fillWidth: true
            Layout.margins: 9
            Layout.leftMargin: 0
            Layout.rightMargin: 0
            height: 407
            ColumnLayout{
                id:clmAlarm
                anchors.fill: parent
                spacing: 9
                Text {
                    text: qsTr("انتخاب زمان")
                    color: MaterialStyle.primaryTextColor
                    font{
                        family:flYekan.name
                        pixelSize: 27
                    }
                }
                Component {
                    id: delegateComponent
                    Label {
                        text: formatText(Tumbler.tumbler.count, modelData)
                        opacity: 1.0 - Math.abs(Tumbler.displacement) / (Tumbler.tumbler.visibleItemCount / 2)
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: MaterialStyle.primaryTextColor
                    }
                }

                RowLayout{
                    Layout.fillWidth: true
                    Layout.rightMargin: 18
                    Layout.leftMargin: 18
                    IconImage {
                        width: 27
                        height: 27
                        Layout.alignment: Qt.AlignVCenter
                        source: "../images/clock-time-nine.png"
                        color: MaterialStyle.iconColor
                    }
                    Text {
                        text: qsTr("زمان")
                        color: MaterialStyle.primaryTextColor
                        font{
                            family:flYekan.name
                        }
                    }
                    Rectangle{
                        color: MaterialStyle.primary300
                        Layout.preferredHeight: 6
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignVCenter
                        radius: 3
                    }
                    Rectangle {
                        id: frame
                        clip: true
                        Layout.alignment: Qt.AlignHCenter
                        Layout.preferredHeight: 170
                        Layout.preferredWidth: 117
                        color: MaterialStyle.primary200
                        radius: 9
                        Row {
                            anchors.fill: parent
                            LayoutMirroring.enabled: false
                            id:rowTumbler
                            Tumbler {
                                id: hoursTumbler
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                model: 24
                                delegate: delegateComponent
                                visibleItemCount: 3
                                font{
                                    family: flYekan.name
                                    pixelSize: 36
                                }
                                onMovingChanged: {
                                    if(!moving)
                                    {
                                        selectedHour = hoursTumbler.currentIndex;
                                    }
                                }
                            }
                            Tumbler {
                                id: minutesTumbler
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                model: 60
                                delegate: delegateComponent
                                visibleItemCount: 3
                                font{
                                    family: flYekan.name
                                    pixelSize: 36
                                }
                                onMovingChanged: {
                                    if(!moving)
                                    {
                                        selectedMinute = minutesTumbler.currentIndex;
                                    }
                                }
                            }
                        }
                    }
                    Rectangle{
                        color: MaterialStyle.primary300
                        Layout.preferredHeight: 6
                        Layout.preferredWidth: 72
                        Layout.alignment: Qt.AlignVCenter
                        radius: 3
                    }
                }

            }
        }
    }
    footer: RowLayout{
        Layout.alignment: Qt.AlignBottom
        spacing: 27
        Layout.leftMargin: 18
        Layout.rightMargin: 18
        Layout.preferredHeight: 54
        JooyaButton{
            id: btnType
            font.pixelSize: 12
            text: "انتخاب"
            Layout.fillWidth: true
            onClicked: {
                timeSelected(hoursTumbler.currentIndex,minutesTumbler.currentIndex);
                close();
            }
        }
        JooyaButton{
            id: btnClose
            text: "بستن"
            font.pixelSize: 12
            highlighted: true
            Layout.fillWidth: true
            onClicked: {
                close();
            }
        }
    }
}
