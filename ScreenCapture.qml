import QtQuick
import Quickshell
import qs.Common
import qs.Modules.Plugins
import qs.Services
import qs.Widgets

PluginComponent {
    id: root

    layerNamespacePlugin: "screen-capture"

    property int langIndex: pluginData.langIndex !== undefined ? pluginData.langIndex : 0
    readonly property bool isZh: root.langIndex === 0
    readonly property var t: ({
        "zh": { "title": "\u622a\u56fe", "area": "\u533a\u57df\u622a\u56fe", "screen": "\u5168\u5c4f\u622a\u56fe", "window": "\u7a97\u53e3\u622a\u56fe" },
        "en": { "title": "Screenshot", "area": "Area", "screen": "Full Screen", "window": "Window" }
    })[root.isZh ? "zh" : "en"]

    function save(key, value) {
        if (root.pluginService) root.pluginService.savePluginData(root.pluginId, key, value);
    }

    horizontalBarPill: Component {
        DankIcon { name: "photo_camera"; size: root.iconSize; color: Theme.widgetIconColor; anchors.centerIn: parent }
    }

    verticalBarPill: Component {
        DankIcon { name: "photo_camera"; size: root.iconSize; color: Theme.widgetIconColor; anchors.horizontalCenter: parent.horizontalCenter }
    }

    popoutContent: Component {
        PopoutComponent {
            id: popoutColumn
            headerText: root.t.title

            Item {
                width: parent.width
                implicitHeight: menuColumn.implicitHeight + Theme.spacingXS

                Column { id: menuColumn; width: parent.width; spacing: 1

                    StyledRect { width: parent.width; height: 32; radius: Theme.cornerRadius; color: areaMouse.containsMouse ? Theme.surfaceContainerHighest : "transparent"
                        Row { anchors.fill: parent; anchors.leftMargin: Theme.spacingXS; spacing: Theme.spacingXS
                            DankIcon { anchors.verticalCenter: parent.verticalCenter; name: "crop_free"; size: 16; color: Theme.surfaceText }
                            StyledText { anchors.verticalCenter: parent.verticalCenter; text: root.t.area; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceText }
                        }
                        MouseArea { id: areaMouse; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { popoutColumn.closePopout(); Quickshell.execDetached(["niri", "msg", "action", "screenshot"]); } }
                    }

                    StyledRect { width: parent.width; height: 32; radius: Theme.cornerRadius; color: screenMouse.containsMouse ? Theme.surfaceContainerHighest : "transparent"
                        Row { anchors.fill: parent; anchors.leftMargin: Theme.spacingXS; spacing: Theme.spacingXS
                            DankIcon { anchors.verticalCenter: parent.verticalCenter; name: "desktop_windows"; size: 16; color: Theme.surfaceText }
                            StyledText { anchors.verticalCenter: parent.verticalCenter; text: root.t.screen; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceText }
                        }
                        MouseArea { id: screenMouse; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { popoutColumn.closePopout(); Quickshell.execDetached(["niri", "msg", "action", "screenshot-screen"]); } }
                    }

                    StyledRect { width: parent.width; height: 32; radius: Theme.cornerRadius; color: windowMouse.containsMouse ? Theme.surfaceContainerHighest : "transparent"
                        Row { anchors.fill: parent; anchors.leftMargin: Theme.spacingXS; spacing: Theme.spacingXS
                            DankIcon { anchors.verticalCenter: parent.verticalCenter; name: "window"; size: 16; color: Theme.surfaceText }
                            StyledText { anchors.verticalCenter: parent.verticalCenter; text: root.t.window; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceText }
                        }
                        MouseArea { id: windowMouse; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { popoutColumn.closePopout(); Quickshell.execDetached(["niri", "msg", "action", "screenshot-window"]); } }
                    }

                    // Language toggle
                    StyledRect { width: parent.width; height: 32; radius: Theme.cornerRadius; color: langMouse.containsMouse ? Theme.surfaceContainerHighest : "transparent"
                        Row { anchors.fill: parent; anchors.leftMargin: Theme.spacingXS; spacing: Theme.spacingXS
                            DankIcon { anchors.verticalCenter: parent.verticalCenter; name: "language"; size: 16; color: Theme.surfaceText }
                            StyledText { anchors.verticalCenter: parent.verticalCenter; text: root.isZh ? "\u4e2d\u6587" : "English"; font.pixelSize: Theme.fontSizeSmall; color: Theme.primary; font.weight: Font.Bold }
                        }
                        MouseArea { id: langMouse; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: { root.langIndex = root.isZh ? 1 : 0; root.save("langIndex", root.langIndex); } }
                    }
                }
            }
        }
    }

    popoutWidth: 200
    popoutHeight: 170
}
