pragma Singleton
import Quickshell
import QtQuick

Singleton {
   id: root

   SystemClock {
      id: clock
      precision: SystemClock.Minutes
   }

   readonly property string hours: Qt.formatDateTime(clock.date, "hh")
   readonly property string minutes: Qt.formatDateTime(clock.date, "mm")
}