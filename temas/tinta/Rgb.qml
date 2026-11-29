// Tema Tinta: acento fijo naranja (el mismo #e2582c del escritorio y del RGB de ratón y teclado).
// Misma interfaz que comun/Rgb.qml (neon, oscuro) para que el resto de la app no cambie.
pragma Singleton
import QtQuick
import "Pal.js" as Pal

QtObject {
    readonly property color neon: Pal.neon
    readonly property color oscuro: Pal.oscuro
}
