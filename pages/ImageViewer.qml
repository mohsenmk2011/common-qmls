import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Shapes
import "../items"
import JooyaQuick.Controls.Material

JooyaDialog {
            id: page
            objectName: "ImageViewerDialog"
            x: 0
            y: 0
            width: mainWindow.width
            height: mainWindow.height
            padding: 0
            font {
                family: flYekan.name
            }

            Material.roundedScale: Material.NotRounded
            property string imageUrl: ""
            Component.onCompleted: {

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
                            source: "../../common/images/window-close.png"
                            fillMode: Image.Pad
                            horizontalAlignment: Image.AlignHCenter
                            verticalAlignment: Image.AlignVCenter
                        }
                        onClicked: {
                            close();
                        }
                    }
                }
            }
            ImageViewerItem{
                        imageUrl: page.imageUrl
                        anchors.fill: parent
            }
}
