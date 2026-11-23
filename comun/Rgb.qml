// Color de acento RGB: recorre el arcoíris con el reloj del sistema.
// Conserva la saturación y el brillo del neón de Pal.js; solo gira el tono.
pragma Singleton
import QtQuick
import "Pal.js" as Pal

QtObject {
    id: rgb
    readonly property int periodo: 20000          // ms para dar la vuelta completa al arcoíris
    property real tono: (Date.now() % periodo) / periodo
    readonly property color _n: Pal.neon
    readonly property color _o: Pal.oscuro
    readonly property color neon: Qt.hsva(tono, _n.hsvSaturation, _n.hsvValue, 1)
    readonly property color oscuro: Qt.hsva(tono, _o.hsvSaturation, _o.hsvValue, 1)
    property Timer reloj: Timer {
        interval: 100; running: true; repeat: true
        onTriggered: rgb.tono = (Date.now() % rgb.periodo) / rgb.periodo
    }
}
