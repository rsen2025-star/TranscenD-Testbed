# Transcend Testbed (Linux)

Connect the X-Plane 12 flight simulator to the PX4 autopilot on a Linux PC, so PX4
flies the BETA Alia 250 and you can watch it on a map in QGroundControl.

Using Windows? See [README.md](README.md).

## How the connection works

```mermaid
flowchart LR
    XP["X-Plane 12<br/>flight simulator"] <-->|"plugin"| PX4["PX4<br/>autopilot"]
    PX4 <--> QGC["QGroundControl<br/>map and buttons"]
```

- **X-Plane** simulates the aircraft and the world.
- **PX4** is the autopilot, the "brain" that flies the aircraft.
- **The plugin** is a small add-on for X-Plane. It is the link between X-Plane and PX4.
- **QGroundControl** shows the aircraft on a map and has buttons to take off and land.

On Linux, all three run on the same computer, so they find each other automatically.

## Before you start

- A PC with **Ubuntu 22.04 or 24.04** and a graphics card that can run X-Plane 12.
- **X-Plane 12** for Linux is installed ([x-plane.com](https://www.x-plane.com/)).
  The Alia 250 is built in, so there is nothing extra to download.
- **QGroundControl** for Linux is downloaded ([qgroundcontrol.com](https://qgroundcontrol.com/)).
  It is a single file. To open it:
  1. Right-click the file and open **Properties**.
  2. Turn on **Executable as Program**.
  3. Double-click the file.

## Set up the connection (one time)

**1. Install PX4.** Open **Terminal** (press Ctrl+Alt+T) and paste these three lines:
```
sudo apt update && sudo apt install -y git
git clone https://github.com/rsen2025-star/TranscenD-Testbed.git ~/Transcend_testbed
bash ~/Transcend_testbed/scripts/setup_px4.sh
```
It asks for your password and can take a while. When it finishes, log out and log
back in.

> Tip: to paste into Terminal, press **Ctrl+Shift+V**.

**2. Install the plugin** (the link between X-Plane and PX4).
1. Close X-Plane.
2. Download `px4xplane-linux-v3.3.8.zip` from the
   [plugin download page](https://github.com/alireza787b/px4xplane/releases/tag/v3.3.8).
   Use this exact version.
3. Unzip it and copy the `px4xplane` folder into `X-Plane 12/Resources/plugins`.
4. Copy [`config.ini`](xplane/config.ini) from this page into
   `X-Plane 12/Resources/plugins/px4xplane/64`, replacing the file already there.
   This turns off a propeller brake that can stop the Alia from climbing.

## Connect and fly (every time)

1. **Open X-Plane** and start a flight with the **BETA Technologies Alia-250**.
2. **Start PX4.** In Terminal, paste these two lines:
   ```
   cd ~/PX4-Autopilot-Me
   make px4_sitl_default xplane_alia250
   ```
   Wait for the message `Waiting for simulator`. The first time takes several minutes.
3. **Connect.** In X-Plane, click **Plugins › PX4 X-Plane › Connect to SITL**.
   Terminal shows `Simulator connected` and then `Ready for takeoff!`.
4. **Open QGroundControl.** The aircraft appears on the map.
5. **Fly.** In QGroundControl, click **Takeoff**. Click **Land** when you're done.
6. **Stop.** Once it has landed, type `shutdown` in Terminal and press Enter.

## Good to know

- Stick to take off, hover and land. With this version, flying forward can make the
  autopilot report a compass problem and fly back home. This is a known issue.
- Don't press **Start Mission** unless you have checked the mission in
  QGroundControl first. The autopilot remembers old missions.

## Help

| Problem | Try this |
| --- | --- |
| X-Plane and PX4 won't connect | Make sure X-Plane isn't paused, then click **Connect to SITL** (X-Plane screen › Plugins › PX4 X-Plane) again. |
| No **PX4 X-Plane** item in the Plugins menu | The `px4xplane` folder is in the wrong place. It must be directly inside `Resources/plugins`. |
| QGroundControl won't open | In Terminal, paste `sudo apt install -y libfuse2t64` (Ubuntu 24.04) or `sudo apt install -y libfuse2` (Ubuntu 22.04), then try again. |

---

These Linux steps follow the Windows setup, which was tested on Windows 10 with
X-Plane 12.4.3. They have not been tested on a Linux PC yet.
Uses [px4xplane](https://github.com/alireza787b/px4xplane) by Alireza Ghaderi
([MIT license](xplane/LICENSE-px4xplane.txt)), [PX4](https://px4.io/),
X-Plane 12 by Laminar Research, and QGroundControl.
