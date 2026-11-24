# Transcend Testbed

Connect the X-Plane 12 flight simulator to the PX4 autopilot, so PX4 flies the
BETA Alia 250 and you can watch it on a map in QGroundControl.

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

## Before you start

- **X-Plane 12** is installed ([x-plane.com](https://www.x-plane.com/)). The Alia 250
  is built in, so there is nothing extra to download.
- **QGroundControl** is installed ([qgroundcontrol.com](https://qgroundcontrol.com/)).

## Set up the connection (one time)

**1. Install Ubuntu** (PX4 runs inside it).
1. Right-click the Start button and open **Terminal (Admin)** or **PowerShell (Admin)**.
2. Paste this line and press Enter:
   ```
   wsl --install -d Ubuntu-24.04
   ```
3. Restart the PC.
4. Open **Ubuntu** from the Start menu and pick a username and password.

> Tip: to paste into the Ubuntu window, right-click.

**2. Install PX4.** In Ubuntu, paste these two lines. Replace `<OWNER>` with the
GitHub account that shared this page.
```
git clone https://github.com/<OWNER>/Transcend_testbed.git ~/Transcend_testbed
bash ~/Transcend_testbed/scripts/setup_px4.sh
```
It asks for your Ubuntu password and can take a while. When it finishes:
1. Close Ubuntu.
2. Run this in PowerShell:
   ```
   wsl --shutdown
   ```

**3. Install the plugin** (the link between X-Plane and PX4).
1. Close X-Plane.
2. Download `px4xplane-windows-v3.3.8.zip` from the
   [plugin download page](https://github.com/alireza787b/px4xplane/releases/tag/v3.3.8).
   Use this exact version.
3. Unzip it and copy the `px4xplane` folder into `X-Plane 12\Resources\plugins`.
4. Copy [`config.ini`](xplane/config.ini) from this page into
   `X-Plane 12\Resources\plugins\px4xplane\64`, replacing the file already there.
   This turns off a propeller brake that can stop the Alia from climbing.

## Connect and fly (every time)

1. **Open X-Plane** and start a flight with the **BETA Technologies Alia-250**.
2. **Start PX4.** In Ubuntu, paste these three lines. The middle line tells PX4
   where X-Plane is.
   ```
   cd ~/PX4-Autopilot-Me
   export PX4_SIM_HOSTNAME=$(ip route | awk '/default/ {print $3; exit}')
   make px4_sitl_default xplane_alia250
   ```
   Wait for the message `Waiting for simulator`. The first time takes several minutes.
3. **Connect.** In X-Plane, click **Plugins › PX4 X-Plane › Connect to SITL**.
   Ubuntu shows `Simulator connected` and then `Ready for takeoff!`.
4. **Open QGroundControl.** The aircraft appears on the map.
5. **Fly.** In QGroundControl, click **Takeoff**. Click **Land** when you're done.
6. **Stop.** Once it has landed, type `shutdown` in Ubuntu and press Enter.

## Good to know

- Stick to take off, hover and land. With this version, flying forward can make the
  autopilot report a compass problem and fly back home. This is a known issue.
- Don't press **Start Mission** unless you have checked the mission in
  QGroundControl first. The autopilot remembers old missions.

## Help

| Problem | Try this |
| --- | --- |
| X-Plane and PX4 won't connect | Make sure X-Plane isn't paused, then click **Connect to SITL(Xplane Screen -> plugins -> PX4 X-plane)** again. Still stuck? Windows Firewall may be blocking it. Open PowerShell (Admin) and paste the line below this table. |
| No **PX4 X-Plane** item in the Plugins menu | The `px4xplane` folder is in the wrong place. It must be directly inside `Resources\plugins`. |
| The aircraft doesn't appear in QGroundControl | Type `hostname -I` in Ubuntu and note the first number. In QGroundControl, open **Application Settings › Comm Links › Add**, choose **UDP**, set the port to `18570`, and add that number as the server. |

Firewall line:
```
New-NetFirewallRule -DisplayName "px4xplane" -Direction Inbound -Protocol TCP -LocalPort 4560 -Action Allow
```

---

Tested on Windows 10, X-Plane 12.4.3 and Ubuntu 24.04.
Uses [px4xplane](https://github.com/alireza787b/px4xplane) by Alireza Ghaderi
([MIT license](xplane/LICENSE-px4xplane.txt)), [PX4](https://px4.io/),
X-Plane 12 by Laminar Research, and QGroundControl.
