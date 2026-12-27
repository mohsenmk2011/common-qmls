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

JooyaDialog {
    id:imageEditorPage

    Material.roundedScale: Material.NotRounded
    height: mainWindow.height
    width: mainWindow.width
    padding: 0

    //=================================[ Editor Properties ]====================================
    property url imageUrl: ""
    property bool clipImageSaved: false
    property alias currentClipRatio: imageEditor.currentRatio
    property bool ratioAppliedForCurrentImage: false
    signal accepted(string url);
    //=================================[ Editor startup ]====================================
    Component.onCompleted: {
        console.log("is loading this image in editor startup => "+imageEditorPage.imageUrl);
        if(imageEditorPage.imageUrl !== null)
        {
            imageEditor.addEditedImageUrl(imageEditorPage.imageUrl);
        }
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
                        if(!imageUtility.loadFromPath(imageViewer.imageUrl))
                        {
                            console.log("image is not read from path");
                            return;
                        }
                        if(!imageUtility.clip(Qt.rect(rectClip.x-rectScaledImage.x,rectClip.y-rectScaledImage.y,rectClip.width,rectClip.height),imageViewer.imageScale))
                        {
                            console.log("cropping image was not succeed");
                            return;
                        }
                        console.log("save croped image => it will save in a random name image => see  imageUtitlity.imageSaved signal");
                        if(!imageUtility.save())
                        {
                            console.log("cropped image was not saved");
                            return;
                        }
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
                        text: "نسبت تصویر"
                    }
                    onClicked: {
                        drawerClipRatio.open();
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
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    visible: imageEditor.editedImagesCount >= 1
                    contentItem: IconImage {
                        source: "../images/undo.png"
                        fillMode: Image.Pad
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "حذف عملیات آخر"
                    }
                    onClicked: {
                        imageEditor.removeLastEditedImageUrl();
                    }
                }
                ToolButton{
                    Layout.preferredHeight: 54
                    Layout.preferredWidth: 54
                    visible: imageViewer.isImageOpened
                    contentItem: IconImage {
                        fillMode: Image.Pad
                        source: "../images/save.png"
                        color: MaterialStyle.iconColor
                    }
                    JooyaToolTip {
                        text: "انتخاب کردن تصویر"
                    }
                    onClicked: {
                        accepted(imageViewer.imageUrl);
                        close();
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
    }
    /// recenters the clip rect inside the scaled image and syncs
    /// imageEditor.clipRect; the size comes from imageEditor.clipSize
    function recenterClipRect(){
        var newX = rectScaledImage.x + (rectScaledImage.width - rectClip.width)/2;
        var newY = rectScaledImage.y + (rectScaledImage.height - rectClip.height)/2;
        rectClip.x = Math.max(rectScaledImage.x, Math.min(newX, rectScaledImage.right - rectClip.width));
        rectClip.y = Math.max(rectScaledImage.y, Math.min(newY, rectScaledImage.bottom - rectClip.height));
        imageEditor.clipRect = Qt.rect(rectClip.x, rectClip.y, rectClip.width, rectClip.height);
    }
    //=================================[ Editor Backend ]===========================================
    ImageUtility{
        id:imageUtility
        onImageSaved:(savedImageUrl)=>{
            console.log("last edited image url => "+savedImageUrl);
            imageViewer.imageUrl =savedImageUrl;
            imageEditor.addEditedImageUrl(savedImageUrl);
        }
    }
    ImageEditorUtility{
        id:imageEditor
        currentRatio: ImageRatioTypes.ImageRatioTypesEnum.Ratio1_1
        onClipRectChanged: {
            console.log("is updateing clip rect to new position or size")
            rectClip.x=imageEditor.clipRect.x
            rectClip.y=imageEditor.clipRect.y
            rectClip.width=imageEditor.clipRect.width
            rectClip.height=imageEditor.clipRect.height
        }
        onScaledImageRectChanged: {
            console.log("is updateing image to new position or size")
            imageViewer.imageItem.x=imageEditor.scaledImageRect.x
            imageViewer.imageItem.y=imageEditor.scaledImageRect.y
        }
        onLastEditedImageUrlChanged:(url) => {
            imageViewer.imageUrl = url;
        }
        onClipSizeChanged: {
            rectClip.width = clipSize.width;
            rectClip.height = clipSize.height;
        }

    }
    //=================================[ Editor UI ]===========================================

    ImageViewerItem{
        id:imageViewer
        anchors.fill: parent
        imageUrl: imageEditorPage.imageUrl
        onImageUrlChanged: {
            // a new image is loaded: let the ratio re-apply once its
            // scaled bounds are known
            imageEditorPage.ratioAppliedForCurrentImage = false;
        }

    }
    Rectangle{
        id:rectClip
        width: imageEditor.clipSize.width
        height: imageEditor.clipSize.height
        x:(parent.width-width)/2
        y:(parent.height-height)/2
        property point dragStartPos: Qt.point(x, y)
        color: MaterialStyle.secondary100
        opacity: 0.27
        border{
            color: MaterialStyle.secondary900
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
    Rectangle{
        id:rectScaledImage
        // position/size of the scaled image expressed in viewport coordinates
        x: imageViewer.contentItem.x
        y: imageViewer.contentItem.y
        width: imageViewer.contentItem.width * imageViewer.imageScale
        height: imageViewer.contentItem.height * imageViewer.imageScale
        color: "transparent"
        border{
            color: "green"
            width: 3
        }
        onWidthChanged: {
            // keep the C++ side in sync with the visible scaled image bounds,
            // so updateClipSize() never sees a 0x0 rect
            imageEditor.scaledImageRect = Qt.rect(x, y, width, height);
            // apply the current ratio once per opened image, when the scaled
            // image bounds are first known
            if(visible && width > 0 && !imageEditorPage.ratioAppliedForCurrentImage)
            {
                imageEditorPage.ratioAppliedForCurrentImage = true;
                imageEditor.updateClipSize(rectScaledImage.width, rectScaledImage.height);
                recenterClipRect();
            }
        }
        onHeightChanged: {
            // keep the C++ side in sync with the visible scaled image bounds
            imageEditor.scaledImageRect = Qt.rect(x, y, width, height);
        }
        onXChanged: {
            // panning moves the scaled image without resizing it
            imageEditor.scaledImageRect = Qt.rect(x, y, width, height);
        }
        onYChanged: {
            // panning moves the scaled image without resizing it
            imageEditor.scaledImageRect = Qt.rect(x, y, width, height);
        }
        visible: imageViewer.isImageOpened
        Text {
            id: txtImageCilppedImageWidth
            text: imageViewer.imageItem.width + " px"
            anchors.top: rectScaledImage.bottom
            anchors.horizontalCenter: rectScaledImage.horizontalCenter
        }
        Text {
            id: txtImageCilppedImageHeight
            text: imageViewer.imageItem.height + " px"
            anchors.left: rectScaledImage.right
            anchors.verticalCenter: rectScaledImage.verticalCenter
        }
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
                imageEditor.addEditedImageUrl(fileDialog.selectedFile);
            }
            onRejected: {
                close();
            }
        }
    }

    //=================================[ Image Clip Ratio Drawer ]==========================
    Drawer{
        id:drawerClipRatio
        width: parent.width
        height: 140
        edge: Qt.BottomEdge
        ColumnLayout{
            anchors.fill: parent
            spacing: 9
            Label{
                text: "نسبت تصویر"
                Layout.leftMargin: 18
                Layout.topMargin: 9
            }
            RowLayout{
                Layout.fillWidth: true
                Layout.leftMargin: 18
                Layout.rightMargin: 18
                spacing: 9
                Repeater{
                    model: ListModel{
                        ListElement{ label: "آزاد";  ratio: ImageRatioTypes.ImageRatioTypesEnum.Free }
                        ListElement{ label: "1:1";   ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio1_1 }
                        ListElement{ label: "16:9";  ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio16_9 }
                        ListElement{ label: "9:16";  ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio9_16 }
                        ListElement{ label: "4:3";   ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio4_3 }
                        ListElement{ label: "3:4";   ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio3_4 }
                        ListElement{ label: "3:2";   ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio3_2 }
                        ListElement{ label: "2:3";   ratio: ImageRatioTypes.ImageRatioTypesEnum.Ratio2_3 }
                    }
                    JooyaButton{
                        required property string label
                        required property int ratio
                        text: label
                        highlighted: imageEditor.currentRatio === ratio
                        onClicked: {
                            imageEditor.currentRatio = ratio;
                            recenterClipRect();
                            drawerClipRatio.close();
                        }
                    }
                }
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
                text: imageViewer.imageItem.width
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
                    console.log("image was opened ===> resize and save it => ");
                    if(!imageUtility.loadFromPath(imageViewer.imageUrl))
                    {
                        console.log("image is not read from path");
                        return;
                    }
                    imageUtility.resize(tfWidth.text,imageViewer.imageItem.height);
                    console.log("save croped image => it will save in a random name image => see  imageUtitlity.imageSaved signal ");
                    if(!imageUtility.save())
                    {
                        console.log("resized image was not saved");
                        return;
                    }
                }
            }
        }
    }
}
