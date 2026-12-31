import QtQuick

Text {
   id: root

   property string icon: ""
   property int size: 0

   text: root.icon
   font {
      family: "Material Symbols Rounded"
      pixelSize: root.size   
      weight: Font.DemiBold
   }
}