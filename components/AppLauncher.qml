import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Controls

import qs.theme

Item {
   id: launcher

   property var apps: DesktopEntries.applications.values.filter(app => app.name.toLowerCase().includes(search.text.toLowerCase())).sort((a, b) => a.name.localeCompare(b.name))
   
   function launch(app) {
      if (!app) return
      app.execute()
      launcher.visible = false
   }
   
   visible: false
   onVisibleChanged: {
      if (visible) {
         search.clear()
         applist.currentIndex = 0
         search.forceActiveFocus()
      }
   }
   
   Rectangle {
      anchors.fill: parent
      color: Theme.bg
      radius: 20

      TextField {
         id: search
         height: 40
         anchors {
            top: parent.top
            left: parent.left
            right: parent.right
            margins: 12
         }
         placeholderText: "search apps..."
         placeholderTextColor: Theme.fg
         background: Rectangle { radius: 9; color: '#161515' }
         color: Theme.fg
         focus: true
         onTextChanged: applist.currentIndex = 0
         Keys.onUpPressed: applist.decrementCurrentIndex()
         Keys.onDownPressed: applist.incrementCurrentIndex()
         Keys.onEscapePressed: launcher.visible = false
         Keys.onReturnPressed: launcher.launch(launcher.apps[applist.currentIndex])
      }

      ListView {
         id: applist
         spacing: 10
         anchors {
            top: search.bottom
            left: parent.left
            right: parent.right
            bottom: parent.bottom
            margins: 12
         }
         clip: true
         model: launcher.apps
         
         delegate: Rectangle {
            required property var modelData
            required property int index
            
            width: ListView.view.width
            height: 50
            radius: 10
            color: ListView.isCurrentItem ? '#161515' : Theme.bg

            Row {
               anchors.left: parent.left
               anchors.leftMargin: 10
               anchors.verticalCenter: parent.verticalCenter
               spacing: 12
               
               IconImage {
                  source: Quickshell.iconPath(modelData.icon, "application-x-executable")
                  implicitSize: 28
               }

               Text {
                  anchors.verticalCenter: parent.verticalCenter
                  text: modelData.name
                  color: Theme.fg
                  font {
                     family: "SF Pro Display"
                     weight: Font.Medium
                     pixelSize: 14
                  }
               }
            }
            MouseArea {
               anchors.fill: parent
               hoverEnabled: true
               onEntered: applist.currentIndex = index
               onClicked: launcher.launch(modelData)
            }
         }
      }
   }
}