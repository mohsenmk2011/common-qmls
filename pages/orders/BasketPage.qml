import QtQuick
import QtQuick.Controls
import "../../javascript/Bootstrap.js" as Bs
import "../../items"
import "../../../app/items"
import QtQuick.Layouts
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import QtQuick.Window
import Jooya
import QtWebView

JooyaFlickable {
    id:root
    objectName: "BasketPage"
    property User user: null
    property string userId: user==null?"":user.userId

    Component.onCompleted: {
        //        appT.findChild(root);
        orderManager.getList(userId,false);
    }
    //    AppTutorialManager{
    //        id:appT
    //    }
    OrderManager{
        id:orderManager
        onBasketIsEmpty: {
            console.log("display message that basket is empty");
            basketIsEmptyItem.visible = true;
        }
        onGetOrderListFinished: {
            basketIsEmptyItem.visible = false;
        }
        onIsProcessingChanged:(isProcessing) => {
            progressIndicator.visible=isProcessing;
        }
    }

    PaymentManager {
        id:paymentManager
        order: order
        onPayRequestSucceed: {
            if(succeed){
                Qt.openUrlExternally(argUrl);
            }
        }
        onBankPageLoaded: {
            console.log("PaymentManager.onBankPageLoaded")
            swipView.setCurrentIndex(1);
        }
        onResultPageStartToLoad: {
            swipView.setCurrentIndex(0);
            console.log("PaymentManager.onResultPageStartToLoad")
        }
        onResultPageLoaded: {
            console.log("PaymentManager.onResultPageLoaded =>basket")
            paymentManager.getResult();
        }
        onPaymentFinished: {
            console.log("PaymentManager.onPaymentFinished | argSucceed=>"+argSucceed);
            order.paid=argSucceed;
            // route the result dialog back to the bank (Mellat) payment result
            dlgPaymentResult.paymentResult = paymentManager.paymentResult;
            if(argSucceed){
                dlgPaymentResult.open();
            }
            else{
                btnPay.enabled=true;
            }
        }
        onIsProcessingChanged:(isProcessing)=> {
            progressIndicator.visible=isProcessing;
        }
    }
    CafebazaarPaymentManager {
        id: cafebazaarManager
        orderId: order.id
        onSkuReceived: (sku)=>{
                           // backend responded with the product SKU -> open Bazaar purchase UI

                           console.log("99999999999999999999[ pay with cafebazzar step 04 ]99999999999999999999");
                           cafebazaarManager.startPurchase(sku);
                       }
        onPurchaseSucceeded: (purchaseToken, sku)=>{
                                 // purchase token received from Bazaar; server verification is
                                 // triggered automatically by the manager (verifyPurchase)
                                 console.log("99999999999999999999[ payment succeed in cafebazzar step 16 ]99999999999999999999");
                                 console.log("purchase token received from Bazaar; server verification is triggered automatically by the manager (verifyPurchase)"+purchaseToken);
                                 console.log("CafebazaarPaymentManager.onPurchaseSucceeded token=>"+purchaseToken);
                                 console.log("CafebazaarPaymentManager.onPurchaseSucceeded sku=>"+sku);
                                 cafebazaarManager.verifyPurchase(purchaseToken,sku);
                             }
        onPurchaseFailed: (message)=> {
                              console.log("CafebazaarPaymentManager.onPurchaseFailed =>"+message);
                              btnCafebazaar.enabled=true;
                          }
        onPurchaseVerified: (paid)=> {
                                console.log("99999999999999999999[ pay with cafebazzar step 16 ]99999999999999999999");
                                console.log(" CafebazaarPaymentManager.onPurchaseVerified paid=>"+paid+" message=>"+message);
                                order.paid=paid;
                                btnCafebazaar.enabled=true;
                            }
        onIsProcessingChanged:(isProcessing)=> {
                                  progressIndicator.visible=isProcessing;
                              }
    }

    contentHeight: basketClm.implicitHeight
    ColumnLayout{
        id:basketClm
        anchors.fill: parent
        spacing: 3
        Item {
            Layout.fillHeight: true
        }
        BasketIsEmptyItem{
            id:basketIsEmptyItem
            // anchors.centerIn: parent
            // anchors.verticalCenter: parent.verticalCenter
            Layout.alignment: Qt.AlignHCenter|Qt.AlignVCenter
            visible: false
        }
        Repeater{
            id:repeaterOrder
            model: orderManager.orders
            visible: !basketIsEmptyItem.visible
            BasketItem {
                order:model
                Material.background: MaterialStyle.primary100
                Material.elevation: 1
                Layout.preferredHeight: 540
                Layout.fillWidth: true
                Layout.leftMargin: 9
                Layout.margins: 9
            }
        }
    }


    ProgressIndicator{
        id: progressIndicator
    }
    OrderPaymentResultDlg{
        id:dlgPaymentResult
        paymentResult: paymentManager.paymentResult
    }
}

