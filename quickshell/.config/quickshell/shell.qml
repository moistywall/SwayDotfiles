import Quickshell
import QtQuick
import QtQuick.Shapes
import Quickshell.Wayland

PanelWindow {
    id: corner
    
    anchors {
        top: true
        left: true
    }

    implicitWidth: 30
    implicitHeight: 30

    color: "transparent"

    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.namespace: "screen-corner"

    mask: Region {}
    
    Shape {
        anchors.fill: parent
    
        ShapePath {
            strokeWidth: -1
            fillColor: "black"
    
            startX: 0
            startY: 0
    
            PathLine {
                x: corner.width
                y: 0
            }
    
            PathArc {
                x: 0
                y: corner.height
    
                radiusX: corner.width
                radiusY: corner.height
    
                direction: PathArc.Counterclockwise 
            }
    
    
        }
    
        PathLine {
            x: 0
            y: 0
        }
    
    }
}
