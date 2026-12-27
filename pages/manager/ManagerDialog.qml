import QtQuick
import QtQuick.Controls
import "../../javascript/Bootstrap.js" as Bs
import Jooya
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import "../../items"
import QtQuick.Layouts
import "../../../app/pages"
JooyaDialog {
    id: root
    padding: 0
    Material.roundedScale: Material.NotRounded
    property bool isRolePageIsVisible: false
    x:root.width===mainWindow.width?0:(mainWindow.width-root.width)/2
    height: mainWindow.height
    width: Bs.bootSize(mainWindow.width,"xs-12 sm-11 md-7 lg-4 xl-4")

    header: ToolBar{
        id: tbheader
        Material.elevation:1
        anchors.margins: 0
        Row{
            anchors.fill: parent
            anchors.margins: 0
            ToolButton{
                contentItem: Image {
                    source:svManaging.depth>1 ? "../../images/back.png": "../../images/window-close.png"
                    fillMode: Image.Pad
                    horizontalAlignment: Image.AlignHCenter
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    tbheader.height--;
                    console.log("tbheader.height"+tbheader.height);
                    if(svManaging.depth>1)
                    {
                        if(isRolePageIsVisible)
                        {
                            isRolePageIsVisible=false;
                        }
                        svManaging.pop();
                    }
                    else{
                        close();
                    }
                }
            }
            ToolButton{
                contentItem: Image {
                    source:"../../images//manager/account-cog.png"
                    fillMode: Image.Pad
                    horizontalAlignment: Image.AlignHCenter
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    svManaging.push("RolePage.qml");
                    isRolePageIsVisible=true;
                }
                visible: !isRolePageIsVisible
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
            ToolButton{
                visible: svManaging.currentItem!=null && svManaging.currentItem.objectName=="UsersPage"
                contentItem: Image {
                    source: "../../images/magnify.png"
                    fillMode: Image.Pad
                    horizontalAlignment: Image.AlignHCenter
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {

                }
            }
        }
    }
    //================================================
    contentItem: StackView{
        id: svManaging
        clip: true
        padding: 0
        anchors.fill: parent
        anchors.topMargin: tbheader.implicitHeight
        initialItem:JooyaGridView {
            id: rootgv
            cellWidth:Bs.bootSize(root.width,"xs-6 sm-4 md-4 lg-3 xl-3")
            cellHeight:170
            delegate: ManagingItem {
                width: rootgv.cellWidth
                height: rootgv.cellHeight
                title:model.title
                imgUrl:model.imageUrl
                targetUrl:model.url
                onItemClicked: {
                    if(model.url ==="discount")
                    {
                        notifyManager.currentType=NotificationTypes.Discount;
                        svManaging.push("../NotifyDisplayPage.qml");
                    }
                    else if(model.url ==="BankCardsDialog")
                    {
                        var c= comBankCardsDialog.createObject(mainWindow);
                        c.open();
                    }
                    else if(model.url ==="BanksDialog")
                    {
                        var b= comBanksDialog.createObject(mainWindow);
                        b.open();
                    }
                    else if(model.url ==="PaymentReceiptsDialog")
                    {
                        var pr= comPaymentReceiptsDialog.createObject(mainWindow);
                        pr.open();
                    }
                    else
                    {
                        svManaging.push(argUrl);
                    }
                }
            }
            model:lmManagingItems
        }
        ListModel{
            id:lmManagingItems
            ListElement{
                title: "کاربران"
                imageUrl:"../../images/manager/search-profile.png"
                url:"UsersPage.qml"
            }
            ListElement{
                title: "نقش ها"
                imageUrl:"../../images/manager/role.png"
                url:"RolePage.qml"
            }
            ListElement{
                title: "تخفیف ها"
                imageUrl:"../../images/discount.png"
                url:"discount"
            }
            ListElement{
                title: "تنظیمات به پرداخت"
                imageUrl:"../../images/manager/behpardakht.png"
                url:"SettingBehpardakhtPage.qml"
            }
            ListElement{
                title: "تنظیمات پیامک"
                imageUrl:"../../images/manager/smartphone.png"
                url:"SettingSmsPage.qml"
            }
            ListElement{
                title: "نوع درخواست"
                imageUrl:"../../images/manager/http.png"
                url:"HttpRequestTypePage.qml"
            }
            ListElement{
                title: "کلمات کلیدی"
                imageUrl:"../../images/manager/keyword.png"
                url:"KeywordPage.qml"
            }
            ListElement{
                title: "کارت های بانکی"
                imageUrl:"../../images/manager/behpardakht.png"
                url:"BankCardsDialog"
            }
            ListElement{
                title: "بانک ها"
                imageUrl:"../../images/manager/behpardakht.png"
                url:"BanksDialog"
            }
            ListElement{
                title: "رسیدهای پرداخت"
                imageUrl:"../../images/manager/behpardakht.png"
                url:"PaymentReceiptsDialog"
            }
            ListElement{
                title: "سرویس پیامک"
                imageUrl:"../../images/manager/smartphone.png"
                url:"SmsServicePage.qml"
            }
        }
    }
    Component{
        id: comBankCardsDialog
        BankCardsDialog{
        }
    }
    Component{
        id: comBanksDialog
        BanksDialog{
        }
    }
    Component{
        id: comPaymentReceiptsDialog
        PaymentReceiptsDialog{
        }
    }
}
