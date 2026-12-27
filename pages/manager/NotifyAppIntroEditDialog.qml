import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Dialogs
import QtQuick.Layouts
import "../../javascript/Bootstrap.js" as Bs
import "../../items"
import ".."
import Jooya
import QtQuick
import QtQml.Models
import QtCore
import JooyaQuick.Controls.Material

JooyaDialog {
    id: notifyEditorDialog
    property Notify notify: null
    Component.onCompleted: {
    }

    Material.roundedScale: Material.NotRounded
    x:root.width===mainWindow.width?0:(mainWindow.width-root.width)/2
    height: mainWindow.height
    width: Bs.bootSize(mainWindow.width,"xs-12 sm-11 md-7 lg-4 xl-4")

    objectName: "NotifyEditor"
    padding: 0
    font {
        family: flYekan.name
    }
    //================================================[ ToolBar ]==================================
    header: ToolBar{
        id: tbheader
        Material.elevation:1
        anchors.margins: 9
        anchors.rightMargin: 18
        anchors.leftMargin: 18

        Row{
            anchors.fill: parent
            anchors.margins: 0
            ToolButton{
                contentItem: Image {
                    source: "../../images/window-close.png"
                    fillMode: Image.Pad
                    horizontalAlignment: Image.AlignHCenter
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    close();
                }
            }
            ToolButton{
                contentItem: Image {
                    source: MaterialStyle.isDark ? "../../images/white-balance-sunny.png":"../../images/weather-night.png"
                    fillMode: Image.Pad
                    horizontalAlignment: Image.AlignHCenter
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    MaterialStyle.invertTheme();
                }
            }
        }
    }
    //================================================[ End of ToolBar ]==================================
    contentItem: Flickable{
        anchors.fill: parent
        contentHeight: mainClm.implicitHeight
        flickableDirection: Flickable.AutoFlickIfNeeded
        clip: true
        ColumnLayout{
            id: mainClm
            anchors.fill: parent
            spacing: 18
            Layout.margins: 0

            Rectangle{
                id:imgContainer
                Layout.fillWidth: true
                Layout.preferredHeight: notifyEditorDialog.height/2
                color: MaterialStyle.primary100
                Layout.alignment: Qt.AlignTop
                ImageItem{
                    id:imgItem
                    imageFile: notify
                    anchors.fill: parent
                    imageFillMode:Image.PreserveAspectCrop
                }
            }
            Pane{
                enabled: !notify.isProcessing
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Layout.preferredHeight: 54
                padding: 0
                Material.elevation: 2
                Material.background: MaterialStyle.primary200
                RowLayout{
                    anchors.fill: parent
                    layoutDirection: Qt.RightToLeft
                    ToolButton{
                        Layout.preferredHeight: 54
                        Layout.preferredWidth: 54
                        enabled: !notify.isProcessing
                        contentItem: IconImage {
                            fillMode: Image.Pad
                            source: "../images/folder-open.png"
                            color: MaterialStyle.iconColor
                        }
                        JooyaToolTip {
                            text: notify.isExists ? "گزینش نگاره ای دیگر" : "گزینش نگاره"
                        }
                        onClicked: {
                            console.log("open image editor");
                            var c= comImageEditor.createObject(mainWindow);
                            c.open();
                        }
                    }
                    ToolButton{
                        Layout.preferredHeight: 54
                        Layout.preferredWidth: 54
                        enabled: !notify.isProcessing
                        visible: notify.isExists && (notify.uploadStatus === FileUploadStatus.NotStarted || notify.uploadStatus === FileUploadStatus.Faild)
                        contentItem: IconImage {
                            fillMode: Image.Pad
                            source: "../images/upload.png"
                            color: MaterialStyle.iconColor
                        }
                        JooyaToolTip {
                            text: "آپلود نگاره"
                        }
                        onClicked: {
                            console.log("=> btn upload clicked -> upload notify image");
                            notify.uploadImage();
                        }
                    }
                    ToolButton{
                        Layout.preferredHeight: 54
                        Layout.preferredWidth: 54
                        enabled: !notify.isProcessing
                        visible: notify.isExists
                        contentItem: IconImage {
                            fillMode: Image.Pad
                            source: "../images/delete.png"
                            color: MaterialStyle.iconColor
                        }
                        JooyaToolTip {
                            text: "زدودن نگاره"
                        }
                        onClicked: {
                            console.log("image.url=> "+notify.url);
                            deleteDialog.open();
                        }
                    }
                    Item {
                        Layout.fillWidth: true
                    }
                }
            }
            TextFieldLabeld{
                id:tfTitle
                title: "عنوان هشدار"
                placeholderText2: "عنوان هشدار"
                text: notify.title
                Layout.fillWidth: true
                Layout.preferredHeight: 54
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Layout.topMargin: 18
                onTextChanged: {
                    notify.title=text;
                }
            }
            RectWithTitle{
                title: "توضیحات هشدار"
                Layout.fillWidth: true
                Layout.preferredHeight: 180
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Layout.topMargin: 18
                Material.background: MaterialStyle.primary100
                Rectangle{
                    id:rectNotifyDescriptionContainer
                    anchors.fill: parent
                    anchors.margins: 9
                    anchors.topMargin: 18
                    clip: true
                    radius: 1
                    color: MaterialStyle.primary200
                    Flickable {
                        id: flickQuestion
                        anchors.fill: parent
                        flickableDirection: Flickable.VerticalFlick
                        contentHeight: clmTextAreaContainer.implicitHeight
                        ColumnLayout{
                            id:clmTextAreaContainer
                            anchors.fill: parent
                            TextArea {
                                id: taDescription
                                background: Rectangle{
                                    color: MaterialStyle.primary200
                                }
                                color: MaterialStyle.primaryTextColor
                                font.pixelSize: 18
                                Layout.topMargin: 18
                                Layout.bottomMargin: 18
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.minimumHeight: 90
                                wrapMode: TextArea.Wrap
                                text:notify.description
                                onTextChanged: {
                                    notify.description=text;
                                }
                            }
                        }
                    }
                }
            }
            TextFieldLabeld {
                id:tfImageName
                title: "نام تصویر"
                placeholderText2: "نام تصویر"
                helpTitle: "نام تصویر اجباری نیست"
                text: notify.imageName
                Layout.fillWidth: true
                Layout.preferredHeight: 54
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                onTextChanged: {
                    notify.imageName = text;
                }
            }
            //================================================ discount ]=========================
            TextFieldLabeld {
                id:tfAmount
                title: "درصد تخفیف"
                placeholderText2:"درصد تخفیف"
                text: notify.amount === 0 ?"":notify.amount
                Layout.fillWidth: true
                Layout.preferredHeight: 54
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                onTextChanged: {
                    notify.amount=text;
                }
            }
            //===================[ end date ]============================
            Row{
                Layout.preferredHeight: 54
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                TextFieldLabeld {
                    id:tfStartDate
                    title: "تاریخ شروع تخفیف"
                    placeholderText2: "تاریخ شروع تخفیف"
                    text: notify.dateString
                    height: 54
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/plus.png"
                    }
                    JooyaToolTip{
                        text: "افزودن یک ساعت یا یک روز به تاریخ شروع"
                    }
                    onClicked: {
                        notify.changeStartHour();
                    }
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/minus.png"
                    }
                    JooyaToolTip{
                        text: "کم کردن یک ساعت یا یک روز از تاریخ شروع"
                    }
                    onClicked: {
                        notify.changeStartHour(false);
                    }
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/update.png"
                    }
                    JooyaToolTip{
                        text: "بروز کردن تاریخ شروع به هم اکنون"
                    }
                    onClicked: {
                        notify.resetDateToNow();
                    }
                }
            }
            //===================[ end date ]============================
            Row{
                Layout.preferredHeight: 54
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                TextFieldLabeld {
                    id:tfEndDate
                    title: "تاریخ پایان تخفیف"
                    placeholderText2: "تاریخ پایان تخفیف"
                    text: notify.endDateString
                    height: 54
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/plus.png"
                    }
                    JooyaToolTip{
                        text: "افزودن یک ساعت یا یک روز به تاریخ پایان"
                    }
                    onClicked: {
                        notify.changeEndHour();
                    }
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/minus.png"
                    }
                    JooyaToolTip{
                        text: "کم کردن یک ساعت یا یک روز از تاریخ پایان"
                    }
                    onClicked: {
                        notify.changeEndHour(false);
                    }
                }
                RoundButton{
                    width: 45
                    height: 45
                    highlighted: true
                    anchors.verticalCenter: parent.verticalCenter
                    contentItem: Image {
                        fillMode: Image.Pad
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.horizontalCenter: parent.horizontalCenter
                        source: "../../images/update.png"
                    }
                    JooyaToolTip{
                        text: "بروز کردن تاریخ پایان به هم اکنون"
                    }
                    onClicked: {
                        notify.resetEndDateToNow();
                    }
                }
            }
            //================================================[ end of discount ]=========================
            RowLayout{
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                Switch{
                    id: swhVisible
                    checked: notify.visible
                    onCheckedChanged: {
                        notify.visible=checked;
                    }
                }
                Label{
                    text: "برای کاربر نمایش داده شود؟"
                    Layout.fillWidth: true
                }
            }
            RowLayout{
                Layout.alignment: Qt.AlignBottom
                spacing: 25
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                JooyaButton{
                    id: btnType
                    font.pixelSize: 12
                    text: "انتخاب ویژگی هشدر"
                    Layout.fillWidth: true
                    onClicked: {
                        typeDialog.open();
                    }
                }
                JooyaButton{
                    id: btnSave
                    text: "ذخیره"
                    font.pixelSize: 12
                    highlighted: true
                    Layout.fillWidth: true
                    onClicked: {
                        notify.save();
                    }
                }
            }
        }
        ScrollBar.vertical: ScrollBar{
            width: 9
        }
        ConfirmationDialog {
            id:deleteDialog
            message: "آیا مایل هستید نگاره را حذف کنید؟"
            onYesClicked: {
                console.log("=> delete notify image");
                notify.deleteImage();
            }
        }
    }
    NotificationTypeEditDialog{
        id:typeDialog
        isInEditPage: true
    }
    Component{
        id:comImageEditor
        ImageEditor{
            imageUrl: notifyEditorDialog.notify.url
            currentClipRatio: ImageRatioTypes.ImageRatioTypesEnum.Ratio16_9
            onAccepted:(url) => {
                           console.log("acceepted url => "+ url)
                           notifyEditorDialog.notify.url = url;
                           notifyEditorDialog.notify.uploadStatus = FileUploadStatus.NotStarted;
                       }
        }
    }
}
