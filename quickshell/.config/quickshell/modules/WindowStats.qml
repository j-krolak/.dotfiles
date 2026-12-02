import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

// CPU / RAM of the focused window's process and all its children.
Item {
  id: root

  // Window currently shown; samplePid is the one being measured, so the old
  // numbers stay up until the new window has a full reading
  property int pid: 0
  property int samplePid: 0
  property string address: ""
  property real prevTicks: 0
  property real prevTotal: 0
  property real cpuPercent: 0
  property real memKiB: 0

  visible: pid > 0
  implicitWidth: content.implicitWidth + 8
  implicitHeight: Theme.fontSize + 7

  Row {
    id: content
    anchors.centerIn: parent
    spacing: 10

    Row {
      anchors.verticalCenter: parent.verticalCenter
      spacing: 4

      StatIcon { text: "\uf4bc" }

      StatValue {
        text: Math.round(root.cpuPercent) + "%"
      }
    }

    Row {
      anchors.verticalCenter: parent.verticalCenter
      spacing: 4

      StatIcon { text: "\uefc5" }

      StatValue {
        text: root.memKiB >= 1048576 ? (root.memKiB / 1048576).toFixed(1) + " GB" : Math.round(root.memKiB / 1024) + " MB"
      }
    }
  }

  Timer {
    interval: 2000
    running: !MinimalState.active
    repeat: true
    triggeredOnStart: true
    onTriggered: statsProcess.running = true
  }

  // CPU needs two samples, so don't wait a full interval for the second one
  Timer {
    id: quickSample
    interval: 700
    onTriggered: statsProcess.running = true
  }

  // Resample right away on focus change
  Connections {
    target: Hyprland
    function onRawEvent(event) {
      // v2 carries only the address, but also repeats on title changes
      if (event.name === "activewindowv2" && event.data !== root.address) {
        root.address = event.data
        statsProcess.running = true
      }
    }
  }

  Process {
    id: statsProcess
    command: [Quickshell.env("HOME") + "/.config/quickshell/scripts/window-stats.py"]

    stdout: StdioCollector {
      onStreamFinished: {
        if (text.trim() === "") {
          root.pid = root.samplePid = 0
          return
        }
        const [pid, ticks, total, ncpu, mem] = text.trim().split(" ").map(Number)
        const samePid = pid === root.samplePid
        const deltaTotal = total - root.prevTotal
        // Very short deltas are too noisy to show
        if (samePid && deltaTotal < 50 * ncpu)
          return
        if (samePid) {
          // Share of the whole machine, same scale as the widgets panel
          root.cpuPercent = Math.max(0, Math.min(100, 100 * (ticks - root.prevTicks) / deltaTotal))
          root.memKiB = mem
          root.pid = pid
        } else {
          quickSample.restart()
        }
        root.samplePid = pid
        root.prevTicks = ticks
        root.prevTotal = total
      }
    }
  }
}
