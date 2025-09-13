import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    property var fonts: Qt.fontFamilies()
    Text {
        anchors.centerIn: parent
        color:Qt.rgba(1,0,0,1)
        text: Qt.md5("hello world")
        font.pointSize: 20
    }
    Rectangle{
        id:cl
        width: 300
        height: 100
        anchors.bottom: parent.bottom
        color: "dodgerblue"
        MouseArea{
            anchors.fill: parent
            onClicked:{
                Qt.quit()
                for(var i=0;i<fonts.length;i++){
                    console.log("["+i+"]"+fonts[i])
                }
                Qt.openUrlExternally("file:///C:/Users/26644/Pictures/infinity/2025-8-22.jpg")
            }
        }
    }
}
