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





















