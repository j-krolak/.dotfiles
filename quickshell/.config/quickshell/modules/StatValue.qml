import QtQuick

Text {
  anchors.verticalCenter: parent.verticalCenter
  color: Theme.barForeground
  font.family: Theme.fontFamily
  font.pixelSize: Theme.fontSize - 2
  font.weight: Font.Medium
  // Equal-width digits keep the chip from jittering on every sample
  font.features: ({ "tnum": 1 })
}
