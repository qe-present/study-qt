import QtQuick
import Qt5Compat.GraphicalEffects

Rectangle {
    id:root
    property bool shadow:true
    property alias radius:root.radius
    layer.enabled: shadow
    layer.effect: DropShadow {
        horizontalOffset: 3
        verticalOffset: 3
        radius: 8
        samples: 16
        color: "#80000000"
        transparentBorder: true
    }

}
