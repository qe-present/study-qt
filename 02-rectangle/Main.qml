import QtQuick
import Qt5Compat.GraphicalEffects

Window {
    width: 640
    height: 480
    visible: true
    Rectangle{
        id:rect
        width:150
        height:80
        radius: 10
        color: "blue"
        layer.enabled: true
        layer.effect: DropShadow {
            transparentBorder: true
            horizontalOffset: 5
            verticalOffset: 5
            radius: 8.0
            samples: 16
            color: "#80000000"
        }



    }

}
