// Tema Tinta: en vez de chaflanes, esquinas redondeadas (misma interfaz que comun/Chaflan.qml).
// Si la pieza no tenía ningún chaflán queda recta, como antes.
import QtQuick
import "Pal.js" as Pal
Rectangle {
    property real tl: 0; property real tr: 0; property real br: 0; property real bl: 0
    property color relleno: "transparent"
    property color borde: "transparent"
    property real grosor: 1
    property bool diagonales: true
    color: relleno
    border.color: borde
    border.width: grosor
    radius: (tl || tr || br || bl) ? Math.min(height / 2, Pal.radio) : 0
    antialiasing: true
}
