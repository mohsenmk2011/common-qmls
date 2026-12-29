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
        persianDatePickerManager.reset()
        // Open on the current month instead of the first page of the window.
        svMonths.currentIndex = persianDatePickerManager.currentMonthIndex
    }

    onVisibleChanged: {
        console.log("PersianDateTimePicker onVisibleChanged "+ visible)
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

    signal dateSelected(date selectedDate);
    PersianDatePickerManager{
        id:persianDatePickerManager
    }

    //================================================[ main column ]==================================


    contentItem: SwipeView {
        id: svMonths
        clip: true
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumHeight: 400
        Repeater {
            model: persianDatePickerManager.listModel
            PersianDateTimeItem{
                monthData: model.monthItem
                onDayClicked: (year, month, day) => {
                    persianDatePickerManager.selectDay(year, month, day)
                    console.log("one date selected in date picker => "+persianDatePickerManager.selectedDate);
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
            enabled: persianDatePickerManager.hasSelection
            onClicked: {
                if (!persianDatePickerManager.hasSelection)
                    return;
                dateSelected(persianDatePickerManager.selectedDate);
                close();
            }
        }
        JooyaButton{
            id: btnOpenTimePicker
            font.pixelSize: 12
            text: "ساعت"
            Layout.fillWidth: true
            onClicked: {
                var c = comTimePicker.createObject(mainWindow);
                c.open();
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

    Component{
        id:comTimePicker
        TimePicker{
            /// set
            selectedHour: persianDatePickerManager.hour
            selectedMinute: persianDatePickerManager.minute

            onTimeSelected:(hour,minute) => {
                console.log("=====[ user has selected this time in time picker dialog ]=======");
                console.log("hour selected => " + hour);
                console.log("minute seleted => " + minute)
                console.log("now set hour and minute of selected date in persianDatePickerManager")
                persianDatePickerManager.hour = hour;
                persianDatePickerManager.minute = minute;
            }
        }
    }
}
