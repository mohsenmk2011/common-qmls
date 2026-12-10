import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import JooyaQuick.Controls.Material
import QtQuick.Dialogs
import Jooya
import QtQuick.Layouts
import "../items"
import "../javascript/JSUtility.js" as Jsu;
import "../javascript/Bootstrap.js" as Bs
import QtCore

Dialog {
    id:imageEditorPage

    Material.roundedScale: Material.NotRounded
    height: mainWindow.height
    width: mainWindow.width

    //=================================[ Editor Properties ]====================================
    property string imageUrl: ""
    property bool imageEditing: false
    property bool clipImageSaved: false
    property size clipSize: Qt.size(100,100)
    property bool isFixedClipSize: true
    property string orginalUrl: ""
    property int reloadCount: 0
    //=================================[ Editor startup ]====================================
    Component.onCompleted: {
        console.log("this image is loaded in editor startup => "+imageEditorPage.imageUrl);
        reloadCount = urlUtility.getQueryValueAsInt("reload",imageFile.url);
        console.log("reloadCount => "+reloadCount);
        orginalUrl = urlUtility.removeAllQueries(imageFile.url);
        console.log("orginalUrl => "+orginalUrl);
    }
    //=================================[ toolbar ]==================================================

    footer: Item{
        Pane{

            height: 54

            anchors.bottom: parent.bottom
            anchors.bottomMargin: 9
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.rightMargin: 9
            anchors.leftMargin: 9
            padding: 0
            Material.elevation: 2
            Material.background: MaterialStyle.secondary100
            RowLayout{
                anchors.fill: parent
                layoutDirection: Qt.RightToLeft
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    visible: !imageViewer.isImageOpened
                    contentItem: IconImage {
                        fillMode: Image.Pad
                        source: "../images/folder-open.png"
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "باز کردن تصویر"
                    }
                    onClicked: {
                        var cd=fileDialogWin.createObject(mainWindow);
                        cd.open();
                    }
                }
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    visible: imageViewer.isImageOpened
                    contentItem: IconImage {
                        fillMode: Image.Pad
                        source: "../images/cut.png"
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "برش تصویر"
                    }
                    onClicked: {
                        console.log("image was opened so cut and save it => ");
                        console.log("scaled rect => "+Jsu.convertToQRect(rectScaledImage));
                        console.log("  clip rect => "+Jsu.convertToQRect(rectClip));
                        if(!imageUtility.loadFromPath(imageUrl))
                        {
                            console.log("image is not read from path");
                            return;
                        }
                        if(!imageUtility.clip(Qt.rect(rectClip.x-rectScaledImage.x,rectClip.y-rectScaledImage.y,rectClip.width,rectClip.height),imageViewer.imageScale))
                        {
                            console.log("cropping image was not succeed");
                            return;
                        }
                        console.log("is going to save image in this url=> "+imageFile.url);
                        if(!imageUtility.save(imageFile.url))
                        {
                            console.log("cropped image was not saved");
                            return;
                        }
                        reloadCount++;
                        imageFile.url = orginalUrl + "?reload="+reloadCount;
                        console.log("orginalUrl => "+orginalUrl);
                        console.log("imageFile.url => "+imageFile.url);
                        imageFile.uploadStatus = FileUploadStatus.NotStarted;
                        imageFile.isExists = true;
                        img.source = imageFile.url;
                        /// get image to visble area
                        // todo:make positon of it to center of page ImageEditorUtility.makeItToCenter ofpage
                        imageEditor.scaledImageRect.x = 0;
                        imageEditor.scaledImageRect.y = 0;
                    }
                }
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    visible: imageViewer.isImageOpened
                    contentItem: IconImage {
                        fillMode: Image.Pad
                        source: "../images/resize.png"
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "تغییر اندازه تصویر"
                    }
                    onClicked: {
                        drawerResizeImage.open();
                    }
                }
                Item {
                    Layout.fillWidth: true
                }
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    contentItem: IconImage {
                        source: "../images/window-close.png"
                        fillMode: Image.Pad
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "بستن ویرایشگر"
                    }
                    onClicked: {
                        close();
                    }
                }
            }
        }
    }

    //=================================[ Editor methods ]===========================================
    /// this method is call when user has selected an image by file dialog
    /// will set url to image viewer
    function setimageurl(url){
        imageViewer.imageUrl = url;
        // imageEditor.clipRect = Jsu.convertToQRect(rectClip);
        // imageEditor.scaledImageRect =  Jsu.convertToQRect(rectScaledImage)
        // imageEditor.imagePosition =  Qt.point(img.x,img.y)
    }
    //=================================[ Editor Backend ]===========================================
    UrlUtility{
        id:urlUtility
    }

    ImageUtility{
        id:imageUtility
    }
    ImageEditorUtility{
        id:imageEditor
        hasFixedClipRect: isFixedClipSize
        onClipRectChanged: {
            console.log("is updateing clip rect to new position or size")
            rectClip.x=imageEditor.clipRect.x
            rectClip.y=imageEditor.clipRect.y
            rectClip.width=imageEditor.clipRect.width
            rectClip.height=imageEditor.clipRect.height
        }
        onScaledImageRectChanged: {
            console.log("is updateing image to new position or size")
            img.x=imageEditor.scaledImageRect.x
            img.y=imageEditor.scaledImageRect.y
        }

    }
    //=================================[ Editor UI ]===========================================

    ImageViewerItem{
        id:imageViewer
        anchors.fill: parent
        imageUrl: imageEditorPage.imageUrl

    }
    Rectangle{
        id:rectClip
        width: clipSize.width
        height: clipSize.height
        x:(parent.width-width)/2
        y:(parent.height-height)/2
        property point dragStartPos: Qt.point(x, y)
        color: "transparent"
        border{
            color: "red"
            width: 2
        }
        DragHandler {
            id: clipDragHandler
            target: rectClip
            acceptedDevices: PointerDevice.Mouse
                             | PointerDevice.TouchScreen
                             | PointerDevice.TouchPad
            acceptedButtons: Qt.LeftButton
            grabPermissions: PointerHandler.CanTakeOverFromAnything

            onActiveChanged: {
                if (active) {
                    // remember the position where the drag started
                    rectClip.dragStartPos = Qt.point(rectClip.x, rectClip.y)
                }
            }
            onTranslationChanged: {
                // rectClip's parent is the zoomable content item, so its
                // unscaled bounds are the clamp limits.
                var maxX = rectClip.parent.width - rectClip.width
                var maxY = rectClip.parent.height - rectClip.height
                rectClip.x = Math.max(0, Math.min(maxX, rectClip.dragStartPos.x + translation.x))
                rectClip.y = Math.max(0, Math.min(maxY, rectClip.dragStartPos.y + translation.y))
            }
        }
    }
    //this rect will draw a border around of scaled image(img)
    // Rectangle{
    //     id:rectScaledImage
    //     property real tx: img.width-width
    //     property real ty: img.height-height

    //     x: img.x+tx/2
    //     y: img.y+ty/2
    //     //        anchors.centerIn: img
    //     width: img.width*img.scale
    //     height: img.height*img.scale
    //     color: "transparent"
    //     border{
    //         color: "green"
    //         width: 3
    //     }
    //     z:img.z+1
    // }
    Text {
        id: txtImageCilppedImageWidth
        text: img.width + "px"
        anchors.bottom: rectScaledImage.bottom
        anchors.horizontalCenter: rectScaledImage.horizontalCenter
    }
    Text {
        id: txtImageCilppedImageHeight
        text: img.height + "px"
        anchors.right: rectScaledImage.right
        anchors.verticalCenter: rectScaledImage.verticalCenter
    }
    //=================================[ FileDialog ]==========================

    Component{
        id: fileDialogWin
        FileDialog {
            id: fileDialog
            title: "Please choose a file"
            fileMode: FileDialog.OpenFile
            currentFolder: StandardPaths.writableLocation(StandardPaths.HomeLocation)
            nameFilters: ["Picture Files(*.jpg *.png)"]
            onAccepted: {
                console.log("user has selected this file => path => " +fileDialog.selectedFile);
                setimageurl(fileDialog.selectedFile);
            }
            onRejected: {
                close();
            }
        }
    }

    //=================================[ Image Resize Drawer ]==========================
    Drawer{
        id:drawerResizeImage
        width: parent.width
        height: 300
        edge: Qt.BottomEdge
        ColumnLayout{
            anchors.fill: parent
            spacing: 18
            TextFieldLabeld{
                id: tfWidth
                title: "پهنای تصویر"
                placeholderText2: "پهنای تصویر"
                text: img.width
                Layout.fillWidth: true
                Layout.preferredHeight: 54
                Layout.leftMargin: 18
                Layout.rightMargin: 18
            }
            JooyaButton{
                id:btnResize
                Layout.topMargin: 9
                text:"تغییر اندازه تصویر"
                onClicked: {
                    console.log("image was opened so cut and save it => ");
                    console.log("image.scale => " +img.scale);
                    console.log("scaled rect => "+Jsu.convertToQRect(rectScaledImage));
                    console.log("  clip rect => "+Jsu.convertToQRect(rectClip));
                    if(!imageUtility.loadFromPath(img.source))
                    {
                        console.log("image is not read from path");
                        return;
                    }
                    imageUtility.resize(tfWidth.text,img.height);

                    console.log("is going to save image in this url=> "+imageFile.url);
                    if(!imageUtility.save(imageFile.url))
                    {
                        console.log("cropped image was not saved");
                        return;
                    }
                    reloadCount++;
                    imageFile.url = orginalUrl + "?reload="+reloadCount;
                    console.log("orginalUrl => "+orginalUrl);
                    console.log("imageFile.url => "+imageFile.url);
                    imageFile.uploadStatus = FileUploadStatus.NotStarted;
                    imageFile.isExists = true;
                    img.source = imageFile.url;
                    /// get image to visble area
                    // todo:make positon of it to center of page ImageEditorUtility.makeItToCenter ofpage
                    imageEditor.scaledImageRect.x = 0;
                    imageEditor.scaledImageRect.y = 0;

                }
            }
        }
    }
}
