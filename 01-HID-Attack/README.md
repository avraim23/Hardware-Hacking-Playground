# 🔴 Operation: Silent Injection — HID Attack Simulation

> **Disclaimer:** This project is for **Educational & Research Purposes Only**. The techniques demonstrated here are used by Red Teams to simulate physical access attacks and help organizations improve their defenses. Do not use this code on systems you do not own.

---

## 📖 Project Overview
As part of my journey into **Hardware Hacking**, I explored the risks associated with physical access and "Human Interface Devices" (HID).

This project simulates a scenario where an attacker uses a low-cost microcontroller (**Digispark ATtiny85**) to bypass perimeter defenses, establish a foothold, and exfiltrate sensitive data—all within seconds.

---

## 🛠️ The Hardware: DigiSpark (ATtiny85)
The weapon of choice for this simulation is the **Digispark ATtiny85**.
*   **Why it's dangerous:** It is extremely cheap, small, and identifies itself as a generic USB keyboard (HID).
*   **The Concept:** Since operating systems inherently trust keyboards, the computer accepts the input without question.

---

## 🚀 Attack Walkthrough (Technical Story)

The attack is divided into three main phases: **Injection**, **Execution**, and **Exfiltration**.

### Phase 1: The Injection (HID Emulation)
Once the device is plugged into the target USB port, the script initiates immediately.
*   **Keystroke Injection:** The DigiSpark sends `GUI + R` to open the Run dialog.
*   **Execution:** It "types" a command to launch PowerShell in a hidden window.
*   **Technique:** Utilizing `DigiKeyboard` library to emulate keystrokes faster than human reaction time.

![Attack Cover Image](cover_image.png)

### Phase 2: The Payload Logic (PowerShell)
The second stage involves a PowerShell script executed in memory. This script acts as an **InfoStealer**.

**Key Functions:**
1.  **Network Reconnaissance:**
    Gathers **IP Address**, **Hostname**, and profiles of previously connected **Wi-Fi Networks**.

2.  **Browser Data & The DPAPI Key:**
    Modern browsers encrypt data using the **Windows Data Protection API (DPAPI)**.
    *   The script targets the **DPAPI Master Keys** and the browser's `Local State` file.
    *   By stealing these keys, an attacker can decrypt saved passwords and cookies on a remote machine, effectively hijacking sessions.

### Phase 3: Data Staging & Exfiltration
*   **Staging:** All gathered files (Logs, Browser Data) are compressed into `full_data.zip`.
*   **Exfiltration:** Utilizing native Windows tools (Living off the Land) like `curl.exe` to upload the archive to a remote server.

![Attack Flow Diagram](attack_flow.png)

---

## 🛡️ Defensive Mitigation

Understanding the attack is only half the battle. Here is how to defend against it:

1.  **Physical Port Blocking:** Block unauthorized USB devices via Group Policy.
2.  **PowerShell Logging:** Enable Script Block Logging to record malicious commands.
3.  **Monitor Native Binaries:** Monitor network connections from `powershell.exe` and `curl.exe`.
4.  **DPAPI Protection:** Monitor access to sensitive folders like `%AppData%`.

![Defense Diagram](defense_diagram.png)

---

## 📁 Repository Structure
*   `README.md`: Project Overview.
*   `docs/OpSec_Tips.md`: Operational Security notes for Red Teamers.
*   `defense/Detection_Logic.ps1`: A script to detect such activities.

---
**Developed by Eng Ibrahim Fahmy**
*Red Teamer | Cyber Security Enthusiast*

#RedTeam #HardwareHacking #CyberSecurity #HIDAttack #DPAPI


![Security Policies](defense_policies.png)
*Detailed Security Policies and Device Control measures.*
