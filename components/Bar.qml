import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls

import qs.theme
import qs.config
import qs.services

PanelWindow {
   id: root

   property string currentMode: ""

   anchors { top: true }
   color: Theme.trans
   implicitHeight: 500 
   implicitWidth: 800
   exclusiveZone: 50
   WlrLayershell.keyboardFocus: app.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

   mask: Region { item: island }

   Rectangle {
      id: island
      anchors {
         top: parent.top
         horizontalCenter: parent.horizontalCenter
         topMargin: 10
      }
      width: app.visible ? 400 : 120
      height: app.visible ? 350 : 40
      color: Theme.bg
      radius:  25

      Text {
         anchors.centerIn: parent
         text: Time.hours + ":" + Time.minutes
         color: Theme.fg
         visible: !app.visible
      }
      Behavior on width { NumberAnimation { duration: 200; easing.type: Easing.OutCubic }}
      Behavior on height { NumberAnimation { duration: 200; easing.type: Easing.OutCubic }}

      AppLauncher {
         id: app
         anchors.fill: parent
      }
   }

   IpcHandler {
      target: "applauncher"
      function toggle(): void {
         app.visible = !app.visible
      }
   }
}