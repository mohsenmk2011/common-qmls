
import QtQuick

Item {
    id: root

    width: 190
    height: 72

    property string stampText: "پرداخت شد"

    property color stampColor: "#B71C2C"
    property color paperColor: "#F5F1E9"

    property real stampRotation: -7
    property real stampOpacity: 0.88

    // Amount of ink imperfections
    property real textureAmount: 1.0

    rotation: stampRotation
    opacity: stampOpacity

    Item {
        id: stampContent
        anchors.fill: parent

        Rectangle {
            anchors.fill: parent

            color: "transparent"
            border.color: root.stampColor
            border.width: 3.2
            radius: 3
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: 5

            color: "transparent"
            border.color: root.stampColor
            border.width: 1.5
            radius: 1
        }

        Text {
            id: stampLabel

            anchors.centerIn: parent

            text: root.stampText

            color: root.stampColor

            font.pixelSize: 36
            font.bold: true
            font.family: flYekan.name

            renderType: Text.NativeRendering
        }
    }

    // Ink texture over the complete stamp
    Canvas {
        id: texture

        anchors.fill: parent

        renderTarget: Canvas.Image

        onPaint: {
            const ctx = getContext("2d")

            ctx.clearRect(0, 0, width, height)

            let seed = 12345

            function random() {
                seed = (seed * 16807) % 2147483647
                return (seed - 1) / 2147483646
            }

            function maskSpot(x, y, radius, alpha) {
                ctx.globalAlpha = alpha
                ctx.fillStyle = root.paperColor

                ctx.beginPath()
                ctx.arc(x, y, radius, 0, Math.PI * 2)
                ctx.fill()
            }

            // 1. Broken ink on the border
            for (let i = 0; i < 100 * root.textureAmount; i++) {

                let side = Math.floor(random() * 4)

                let x = random() * width
                let y = random() * height

                if (side === 0) y = random() * 9
                if (side === 1) y = height - random() * 9
                if (side === 2) x = random() * 9
                if (side === 3) x = width - random() * 9

                maskSpot(
                    x,
                    y,
                    0.4 + random() * 1.8,
                    0.15 + random() * 0.5
                )
            }

            // 2. Missing ink and small scratches
            for (let i = 0; i < 100 * root.textureAmount; i++) {

                let x = 15 + random() * (width - 30)
                let y = 12 + random() * (height - 24)

                ctx.globalAlpha = 0.15 + random() * 0.5
                ctx.fillStyle = root.paperColor

                ctx.save()
                ctx.translate(x, y)
                ctx.rotate(random() * Math.PI)

                ctx.fillRect(
                    0,
                    0,
                    1 + random() * 4,
                    0.4 + random() * 1.2
                )

                ctx.restore()
            }

            // 3. Uneven ink density / darker ink spots
            for (let i = 0; i < 35 * root.textureAmount; i++) {

                let x = 10 + random() * (width - 20)
                let y = 5 + random() * (height - 10)

                let radius = 0.4 + random() * 1.2

                ctx.globalAlpha = 0.12 + random() * 0.3
                ctx.fillStyle = root.stampColor

                ctx.beginPath()
                ctx.arc(x, y, radius, 0, Math.PI * 2)
                ctx.fill()
            }

            // 4. Ink bleeding around the stamp
            for (let i = 0; i < 28 * root.textureAmount; i++) {

                let side = Math.floor(random() * 4)

                let x = random() * width
                let y = random() * height

                if (side === 0) y = 1 + random() * 4
                if (side === 1) y = height - 1 - random() * 4
                if (side === 2) x = 1 + random() * 4
                if (side === 3) x = width - 1 - random() * 4

                ctx.globalAlpha = 0.12 + random() * 0.18
                ctx.fillStyle = root.stampColor

                ctx.beginPath()
                ctx.arc(
                    x,
                    y,
                    0.5 + random() * 1.4,
                    0,
                    Math.PI * 2
                )
                ctx.fill()
            }

            ctx.globalAlpha = 1.0
        }

        Component.onCompleted: requestPaint()
    }
}
