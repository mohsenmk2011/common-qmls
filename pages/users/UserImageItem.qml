import QtQuick
import QtQuick.Controls
import Jooya
import QtQuick.Layouts
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import "../../items"

Rectangle{
    id:itemimg
    property UserImage userImage: null
    color: MaterialStyle.primary200

    ImageItem{
        imageFile: userImage
        defaultImageUrl: "../../images/account.png"
        anchors.fill: parent
        TagItem{
            text: userImage.persianDate == "" ? "تاریخ تصویر" : userImage.persianDate
            fontFamily: flYekan.name
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 9
            anchors.left: parent.left
            anchors.leftMargin: 9
        }
    }
}
