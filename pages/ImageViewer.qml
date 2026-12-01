import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Shapes
import "../items"
import JooyaQuick.Controls.Material

Page {
            id: page
            property string imageUrl: ""
            Component.onCompleted: {

            }
            ImageViewerItem{
                        imageUrl: page.imageUrl
                        anchors.fill: parent
            }
}
