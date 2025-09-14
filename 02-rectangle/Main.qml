import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    ProgressBar {
        id: circle_progress
        anchors.centerIn: parent
        value: 50

        //测试用，循环设置进度值
        NumberAnimation on value {
            from: 0
            to: 100
            duration: 5000
            loops: 2
        }

    }
}
