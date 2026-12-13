import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: root

    // Month to render, injected by the picker's delegate (model.monthItem).
    property var monthData: null

    property var calWidth: parent.width
    property var calHeight: parent.height

    property color yearRectColor: "#edf0f5"
    property color monthRectColor: "transparent"
    property color dayNameRectColor: "transparent"
    property color dayNumberBackColor: "#edf0f5"
    property color daysTextColor: "black"
    property color selectedDayColor: "red"
    property int selectedDayBorderWidth: 3

    gradient : Gradient {
        GradientStop {
            position: 0.0
            color:"#008dcd"
        }
        GradientStop {
            position: 1.0
            color: "#00d8eb"
        }
    }

    // Day tapped in this month — the picker forwards it to
    // PersianDatePickerManager.selectDay() which converts to QDateTime.
    signal dayClicked(int year, int month, int day)

    // Locally highlighted day (per month view); cleared when the month changes.
    property int selectedDay: 0

    property int cellMax: daysGrid.height / 7
    property int maxPointSize: 20

    clip: true

    onMonthDataChanged: {
        selectedDay = 0
    }

    ColumnLayout{
        id: calendarRect
        anchors.fill: parent
        spacing: 0

        Rectangle{
            id: yearRectId
            radius: 5
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignTop
            Layout.margins: 9
            Layout.preferredHeight: 50

            color: yearRectColor

            Text {
                id: yearTextId
                // "فروردین ۱۴۰۴" — title arrives with Persian digits from C++.
                text: monthData ? monthData.title : ""
                font.pointSize:36
                font.family: flIranSanse.name
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
            }
        }
        GridView {
            id: dayNamesRow
            interactive: false
            layoutDirection: Qt.RightToLeft
            Layout.preferredHeight: 45
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignTop
            cellWidth: width/7
            cellHeight: 45
            model: monthData ? monthData.dayNames : []

            delegate:Rectangle{
                width: dayNamesRow.cellWidth
                height: dayNamesRow.cellHeight
                color: "transparent"
                required property string modelData
                Text {
                    anchors.centerIn: parent
                    text: modelData
                    font.pointSize: 12
                    font.family: flIranSanse.name
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
        GridView {
            id: daysGrid
            interactive: false
            layoutDirection: Qt.RightToLeft

            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.alignment: Qt.AlignTop
            cellWidth: width/7
            cellHeight: width/7

            model: monthData ? monthData.days : []

            delegate: Rectangle {
                required property var modelData
                required property int index

                readonly property bool empty: modelData.isEmpty
                readonly property bool isToday: modelData.isToday
                readonly property bool isSelected: root.selectedDay === modelData.day && !empty

                width: 54
                height: width
                radius: width
                border.color: isSelected || isToday ? root.selectedDayColor : root.dayNumberBackColor
                border.width: root.selectedDayBorderWidth
                color: root.dayNumberBackColor

                MouseArea {
                    anchors.fill: parent

                    onClicked: {
                        if (modelData.isEmpty)
                            return
                        root.selectedDay = modelData.day
                        root.dayClicked(root.monthData.year, root.monthData.month, modelData.day)
                    }
                }

                Text {
                    // Persian-digit text comes precomputed from C++.
                    visible: !empty
                    text: modelData.text
                    color: isSelected || isToday ? root.selectedDayColor : root.daysTextColor
                    font.pointSize: 16
                    font.family: flIranSanse.name
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

        }
    }
    //==============[ end of ColumnLayout ]==============
}
