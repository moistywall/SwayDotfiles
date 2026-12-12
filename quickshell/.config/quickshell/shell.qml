import Quickshell
import QtQuick

PanelWindow {
    anchors {
        bottom: true
        right: true
    }

    implicitWidth: 240
    implicitHeight: 60

    color: "#202020"
    exclusionMode: ExclusionMode.Ignore

    Text {
        anchors.centerIn: parent
        text: "My Desktop"
        color: "#b00020"
        font.pixelSize: 18
    }
    
}
