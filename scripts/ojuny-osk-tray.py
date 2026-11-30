#!/usr/bin/env python3
"""Minimal StatusNotifierItem tray for the on-screen keyboard."""

import os
import shutil
import subprocess
import sys
import time

from gi.repository import GLib
from pydbus import SessionBus
from pydbus.generic import signal

ITEM_PATH = "/StatusNotifierItem"
WATCHER_NAME = "org.kde.StatusNotifierWatcher"
WATCHER_PATH = "/StatusNotifierWatcher"


def status_icon_pixmap(size):
    """Draw a white keyboard on a transparent background as ARGB32 pixels."""

    pixels = bytearray(size * size * 4)

    def fill(x0, y0, x1, y1, alpha):
        for y in range(max(0, y0), min(size, y1)):
            for x in range(max(0, x0), min(size, x1)):
                offset = (y * size + x) * 4
                pixels[offset] = alpha
                pixels[offset + 1] = 255 if alpha else 0
                pixels[offset + 2] = 255 if alpha else 0
                pixels[offset + 3] = 255 if alpha else 0

    margin = max(1, size // 16)
    left = margin
    right = size - margin
    top = size * 5 // 16
    bottom = size * 11 // 16
    fill(left, top, right, bottom, 255)

    inner_left = left + max(1, size // 16)
    inner_right = right - max(1, size // 16)
    key_width = max(1, (inner_right - inner_left) // 4)
    for row in range(2):
        key_top = top + max(1, size // 16) + row * max(2, size // 8)
        key_bottom = key_top + max(1, size // 16)
        for column in range(4):
            key_left = inner_left + column * key_width
            fill(key_left, key_top, key_left + max(1, key_width - 1), key_bottom, 0)

    return bytes(pixels)


def status_icon_pixmaps():
    return [(size, size, status_icon_pixmap(size)) for size in (16, 32)]


class StatusNotifierItem:
    """
    <node>
      <interface name="org.kde.StatusNotifierItem">
        <property name="Category" type="s" access="read"/>
        <property name="Id" type="s" access="read"/>
        <property name="Title" type="s" access="read"/>
        <property name="Status" type="s" access="read"/>
        <property name="IconName" type="s" access="read"/>
        <property name="IconPixmap" type="a(iiay)" access="read"/>
        <property name="Menu" type="o" access="read"/>
        <property name="ItemIsMenu" type="b" access="read"/>
        <property name="ToolTip" type="(sa(iiay)ss)" access="read"/>
        <method name="Activate">
          <arg name="x" type="i" direction="in"/>
          <arg name="y" type="i" direction="in"/>
        </method>
        <method name="SecondaryActivate">
          <arg name="x" type="i" direction="in"/>
          <arg name="y" type="i" direction="in"/>
        </method>
        <method name="ContextMenu">
          <arg name="x" type="i" direction="in"/>
          <arg name="y" type="i" direction="in"/>
        </method>
        <method name="Scroll">
          <arg name="delta" type="i" direction="in"/>
          <arg name="orientation" type="s" direction="in"/>
        </method>
        <signal name="NewIcon"/>
        <signal name="NewStatus">
          <arg name="status" type="s"/>
        </signal>
        <signal name="NewToolTip"/>
      </interface>
    </node>
    """

    Category = "ApplicationStatus"
    Id = "ojuny-osk"
    Title = "On-screen keyboard"
    Status = "Active"
    IconName = "input-keyboard"
    IconPixmap = status_icon_pixmaps()
    Menu = "/NO_DBUSMENU"
    ItemIsMenu = False
    ToolTip = (
        "input-keyboard",
        [],
        "On-screen keyboard",
        "Toggle keyboard",
    )

    NewIcon = signal()
    NewStatus = signal()
    NewToolTip = signal()

    def __init__(self, toggle):
        self.toggle = toggle

    def Activate(self, x, y):
        if shutil.which(self.toggle) is None:
            print(f"ojuny-osk-tray: toggle not found: {self.toggle}", file=sys.stderr)
            return
        subprocess.Popen(
            [self.toggle],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )

    def SecondaryActivate(self, x, y):
        self.Activate(x, y)

    def ContextMenu(self, x, y):
        self.Activate(x, y)

    def Scroll(self, delta, orientation):
        pass


def register(bus, name):
    for _ in range(30):
        try:
            watcher = bus.get(WATCHER_NAME, WATCHER_PATH)
            watcher.RegisterStatusNotifierItem(name)
            return
        except Exception:
            time.sleep(1)
    raise RuntimeError("StatusNotifierWatcher is not available")


def main():
    toggle = os.environ.get("OJUNY_OSK_TOGGLE", "ojuny-osk-toggle")
    bus = SessionBus()
    name = f"org.kde.StatusNotifierItem-{os.getpid()}-1"
    bus.publish(name, (ITEM_PATH, StatusNotifierItem(toggle)))
    register(bus, name)
    GLib.MainLoop().run()


if __name__ == "__main__":
    main()
