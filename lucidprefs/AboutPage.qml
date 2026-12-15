import QtQuick
import Quickshell
import qs

Column {
    id: page

    readonly property var components: [{
        "name": "lucidbar",
        "desc": I18n.tr("Status bar - workspaces, media, tray, clock, bluetooth, network, notifications, system")
    }, {
        "name": "luciddocks",
        "desc": I18n.tr("Dock, application launcher, wallpaper and theme strips, power menu")
    }, {
        "name": "lucidprefs",
        "desc": I18n.tr("This settings app")
    }, {
        "name": "lucidlock",
        "desc": I18n.tr("Lock screen")
    }, {
        "name": "lucidosd",
        "desc": I18n.tr("Volume and brightness on-screen display")
    }, {
        "name": "lucidshot",
        "desc": I18n.tr("Captures, markup, pins and the screen recorder")
    }, {
        "name": "lucidmoji",
        "desc": I18n.tr("Emoji and GIF picker")
    }, {
        "name": "lucidnews",
        "desc": I18n.tr("What's new: the sheet a new version opens with")
    }]
    readonly property var commands: [{
        "cmd": "qs ipc call settings open",
        "desc": I18n.tr("Open this app - also >settings in the launcher")
    }, {
        "cmd": "qs ipc call settings toggle",
        "desc": I18n.tr("Open or close it")
    }, {
        "cmd": "qs ipc call settings bar",
        "desc": I18n.tr("Open straight to a page - also general, dock")
    }, {
        "cmd": "qs ipc call -- settings show about",
        "desc": I18n.tr("Any page by name. The separator before the target is required whenever a function takes an argument.")
    }, {
        "cmd": "qs ipc call launcher toggle",
        "desc": I18n.tr("Application launcher")
    }, {
        "cmd": "qs ipc call launcher wallpaper",
        "desc": I18n.tr("Wallpaper strip")
    }, {
        "cmd": "qs ipc call launcher theme",
        "desc": I18n.tr("Theme strip")
    }, {
        "cmd": "qs ipc call launcher power",
        "desc": I18n.tr("Power menu")
    }]

    // set by Settings while the page is on screen
    property bool pageShown: false

    spacing: Theme.dp(26)
    onPageShownChanged: {
        if (page.pageShown)
            hero.enter();

    }

    AboutHero {
        id: hero

        width: parent.width
        live: page.pageShown
    }

    SettingCard {
        title: I18n.tr("COMMAND LINE")

        Repeater {
            model: page.commands

            SettingRow {
                id: cmdRow

                required property var modelData
                required property int index

                title: cmdRow.modelData.cmd
                monoTitle: true
                description: cmdRow.modelData.desc
                showDivider: cmdRow.index < page.commands.length - 1
            }

        }

    }

    SettingCard {
        title: I18n.tr("COMPONENTS")

        Repeater {
            model: page.components

            SettingRow {
                id: compRow

                required property var modelData
                required property int index

                title: compRow.modelData.name
                description: compRow.modelData.desc
                showDivider: compRow.index < page.components.length - 1
            }

        }

    }

    SettingCard {
        title: I18n.tr("CONFIGURATION")

        SettingRow {
            title: I18n.tr("Settings file")
            description: I18n.tr("~/.config/quickshell/lucidprefs/prefs.json")
            showDivider: false

            M3Button {
                text: I18n.tr("Open folder")
                onClicked: Quickshell.execDetached(["sh", "-c", "xdg-open ~/.config/quickshell/lucidprefs"])
            }

        }

    }

}
