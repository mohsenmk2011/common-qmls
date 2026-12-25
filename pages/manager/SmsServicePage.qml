import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import QtQuick
import QtQml.Models
import "../../items"
import "../../javascript/Bootstrap.js" as Bs
import Jooya
import JooyaQuick.Controls.Material

//==============================[ sms service page ]==============================
// manager page for the android SmsService: starts and stops the foreground
// service that captures new bank sms and uploads them to the server.
// the running state is read back from android (SmsServiceManager.isRunning),
// polled while the page is open: the service runs in its own process.
JooyaFlickable{
    id: root
    Component.onCompleted: {
        smsService.refresh();
        bankManager.getList();
    }

    SmsServiceManager{
        id: smsService
    }

    // refreshing the bank list here keeps bank_cache (the sender id -> bank
    // map the java SmsReceiver matches against) current: without this it is
    // only refreshed when BanksDialog.qml is opened, and a bank added or
    // enabled after that is silently not captured.
    BankManager{
        id: bankManager
    }

    AndroidPermissionManager{
        id: permissionManagerSms
    }

    // android 13+ hides every notification (including the foreground service
    // one) until POST_NOTIFICATIONS was granted at runtime; BankSmsDialog.qml
    // requests it too, but this page must not rely on that dialog being opened
    // first. on android 12 and below the request is granted automatically.
    // the SMS permissions are requested here as well: without RECEIVE_SMS the
    // system never delivers SMS_RECEIVED to SmsReceiver, so the service runs
    // but no new sms is ever captured. on android 12 and below RECEIVE_SMS is
    // also a runtime permission, so this request is needed there too.
    function startSmsService(){
        permissionManagerSms.requestNotification();
        permissionManagerSms.requestSms();
        smsService.startService();
    }

    Timer{
        id: tmrState
        interval: 1500
        repeat: true
        running: true
        onTriggered: {
            smsService.refresh();
        }
    }

    contentHeight: 700
    ColumnLayout{
        id: mainClm
        anchors.fill: parent
        anchors.rightMargin: 16
        anchors.leftMargin: 16
        anchors.topMargin: 18
        spacing: 15

        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 72
            radius: 9
            color: MaterialStyle.primary100
            RowLayout{
                anchors.fill: parent
                anchors.rightMargin: 18
                anchors.leftMargin: 18
                spacing: 18
                Text {
                    text: "سرویس پیامک"
                    font.family: flYekan.name
                    font.pixelSize: 16
                    color: MaterialStyle.primaryTextColor
                }
                Item {
                    Layout.fillWidth: true
                }
                Switch{
                    id: swhService
                    checked: smsService.isRunning
                    enabled: !smsService.isProcessing
                    onToggled: {
                        if(checked){
                            root.startSmsService();
                        }
                        else{
                            smsService.stopService();
                        }
                    }
                }
            }
        }

        Text {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "سرویس پیامک، پیامک های جدید بانک ها را روی سرور ذخیره می کند. " +
                  "اگر اینترنت نباشد، پیامک روی گوشی ذخیره می شود و بعد از وصل شدن اینترنت به سرور ارسال می شود."
            font.family: flYekan.name
            font.pixelSize: 13
            color: MaterialStyle.primaryTextColor
        }

        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 54
            radius: 9
            color: MaterialStyle.primary100
            RowLayout{
                anchors.fill: parent
                anchors.rightMargin: 18
                anchors.leftMargin: 18
                spacing: 18
                Text {
                    text: smsService.isRunning ? "سرویس در حال اجراست" : "سرویس متوقف است"
                    font.family: flYekan.name
                    font.pixelSize: 14
                    color: MaterialStyle.primaryTextColor
                }
                Item {
                    Layout.fillWidth: true
                }
                TagItem{
                    text: smsService.isRunning ? "فعال" : "غیرفعال"
                    textFont.pixelSize: 11
                }
            }
        }

        JooyaButton{
            id: btnStart
            Layout.fillWidth: true
            text: "شروع سرویس"
            highlighted: true
            enabled: !smsService.isProcessing && !smsService.isRunning
            onClicked: {
                root.startSmsService();
            }
        }
        JooyaButton{
            id: btnStop
            Layout.fillWidth: true
            text: "توقف سرویس"
            enabled: !smsService.isProcessing && smsService.isRunning
            onClicked: {
                smsService.stopService();
            }
        }

        Item{
            Layout.fillHeight: true
        }
    }

    ScrollBar.vertical: ScrollBar{
        width: 8
    }
}
