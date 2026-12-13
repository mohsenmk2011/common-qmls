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
    LayoutMirroring.enabled: true
    LayoutMirroring.childrenInherit: true

    onVisibleChanged: {
        console.log("PersianDateTimePicker onVisibleChanged "+ visible)
        backShortcutPersianDatePicker.enabled = visible
        backShortcut.enabled = !visible;
        if (visible)
            persianDatePickerManager.reset()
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
                dateSelected(persianDatePickerManager.selectedDate);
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
