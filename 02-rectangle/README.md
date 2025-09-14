# 最简 Rectangle（蓝色矩形）

```javascript
import QtQuick 2.15

Rectangle {
    width: 100
    height: 100
    color: "steelblue"
}
```



# 圆角 + 边框

```javascript
Rectangle {
    width: 140; height: 80
    color: "#3498db"
    radius: 12                 // 四个角统一圆角
    border { color: "#2980b9"; width: 2 }
}
```

# 渐变填充

```js
Rectangle {
    width: 200; height: 100
    gradient: Gradient {
        GradientStop { position: 0.0; color: "#00c6ff" }
        GradientStop { position: 1.0; color: "#0072ff" }
    }
    radius: 10
}
```

![](asset/PixPin_2025-09-13_22-51-12.png)

# 胶囊形（高度一半圆角）

```js
    Rectangle{
        width:180
        height:50
        radius:height/2   // 胶囊效果
        border.color:"#27ae60"
        border.width:1

    }
```

![](asset/PixPin_2025-09-13_22-56-30.png)

# 自带阴影的矩形（QtGraphicalEffects）

```js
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
```



![](asset/PixPin_2025-09-14_00-15-31.png)

# 自定义可复用圆角矩形组件

在 IRect.qml中

```javascript
import QtQuick
import Qt5Compat.QtGraphicalEffects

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

```



在main.qml中

```js
import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    Row{
        anchors.centerIn: parent
        spacing:20
        IRect{
            width:80
            height:80
            radius:0
            color:"#e74c3c"
        }
        IRect{
            width:80
            height:80
            radius:15
            color:"#f39c12"
        }
        IRect{
            width:80
            height:80
            radius:40
            color:"#2ecc71"
            shadow:false
        }
    }


}

```



![](asset/PixPin_2025-09-14_14-59-01.png)

# 居中渐变圆角矩形 + 文字



## anchors.centerIn:parent是什么意思

**把当前项的中心点，牢牢地对齐到父项的中心点**——无论父项以后怎么变大/变小，子项都会一直保持在正中央

```js
import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    Rectangle{
        anchors.centerIn:parent
        width:200
        height:100
        radius:15
        gradient:Gradient{
            GradientStop{position:0;color:"#833ab4"}
            GradientStop{position:1;color:"#fd1d1d"}
        }
        Text{
            anchors.centerIn:parent
            text:"Hello, Qt6"
            color:"white"
            font.pixelSize:20
        }
    }


}

```



![](asset/PixPin_2025-09-14_15-13-27.png)

# 环形进度条

## anchors.fill:parent

`anchors.fill: parent` 是一个**非常常见且高效的布局方式**，用于将当前元素的**几何形状（位置和大小）完全绑定到其父元素**上4

在ProgressBar.qml文件中



```js
//CircleProgress
import QtQuick
import Qt5Compat.GraphicalEffects

ConicalGradient {
    id: control
    width: 200
    height: 200

    property int barWidth: 20
    property color foregroundColor: Qt.rgba(0,0.5,0,1)
    property color backgroundColor: Qt.rgba(0.7,0.7,0.7,1)
    property color textColor: Qt.rgba(0,0.5,0,1)
    property double minValue: 0
    property double maxValue: 100
    property double value: 0
    property double __progress: value/(maxValue-minValue)

    smooth: true
    antialiasing: true
    source: Rectangle {
        width: control.width
        height: control.height
        color: "transparent"
        border.color: control.backgroundColor
        border.width: control.barWidth
        radius: width / 2
    }

    gradient: Gradient {
        GradientStop { position: 0.0; color: control.foregroundColor }
        GradientStop { position: control.__progress; color: control.foregroundColor }
        GradientStop { position: control.__progress + 0.00001; color: control.backgroundColor }
        GradientStop { position: 1.00001; color: control.backgroundColor }
    }

    //具体的设置可以再单独引出来
    Text{
        anchors.centerIn: parent
        text: (control.__progress*100).toFixed(2)+" %"
        font.pixelSize: 20
        color: control.textColor
    }
}

```

main.qml中

```js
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
            running: true
            loops: Animation.Infinite
        }

    }
}

```



