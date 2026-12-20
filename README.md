<div align="center">

# RUIN

**Read-only Windows scanner for Minecraft Java screenshares (1.21.1 – 26.x)**

![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0B0B0C?style=flat-square&logo=windows&logoColor=white)
![Read only](https://img.shields.io/badge/Scanning-Read--Only-111827?style=flat-square)
![Offline report](https://img.shields.io/badge/Report-Offline%20HTML-111827?style=flat-square)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-7F1D1D?style=flat-square)

</div>

---

## What it does

You run it on the PC being checked. It scans, then gives you one offline HTML report that shows what it found, where, when, and why it matters. It never deletes or changes anything.

- Checks Minecraft files, the running game, Windows history, 2-PC proxy indicators, and signs of cleanup or tampering
- Weighs findings against each other and shows a confidence level on every one
- Saves a single report file you can open anywhere, with no internet needed
- Minimal dark interface that stays on top so it doesn't get lost behind Discord or the game

---

## How a scan works

```mermaid
flowchart LR
    A["Launch"] --> B{"Mode"}
    B -->|Standard| C["Read-only scan"]
    B -->|RUIN Mode| D["Snapshot, close game, compare"]
    C --> E["1. Archives"]
    D --> E
    E --> F["2. Runtime"]
    F --> G["3. Integrity"]
    G --> H["4. Correlate and score"]
    H --> I["Sealed HTML report"]
```

The four stages only ever move forward.

### Standard mode

Looks at the PC as it is and leaves the game open.

### RUIN Mode

Records the live session, closes the game in a controlled way, then compares what changed. Some cheats react when the game exits, and this is how that shows up. If the game isn't running, it just does a normal scan.

```mermaid
sequenceDiagram
    participant S as Staff
    participant R as RUIN
    participant G as Minecraft
    participant W as Windows
    S->>R: Start in RUIN Mode
    R->>G: Snapshot the live session
    R->>W: Record system state
    R->>G: Close the game safely
    R->>W: Watch what changes
    R->>S: Report with before and after
```

---

## What it covers

```mermaid
flowchart TD
    R["RUIN"] --> A["Game files<br/>mods and jars"]
    R --> B["Running game<br/>process and launch setup"]
    R --> C["Windows history<br/>runs, downloads, deletions"]
    R --> D["Tampering<br/>cleanup and log edits"]
    R --> E["Environment<br/>fresh installs, VMs"]
    R --> F["Peripherals & Network<br/>input software, macros, 2-PC proxies"]
    R --> G["Accounts<br/>public usernames and UUIDs"]
```

No single check decides anything. Findings are weighed against each other.

---

## The report

```mermaid
flowchart LR
    R["Report"] --> A["Verdict"]
    R --> B["Detections"]
    R --> C["Warnings"]
    R --> D["Integrity"]
    R --> E["RUIN session"]
    R --> F["Accounts"]
    R --> G["Timeline"]
    R --> H["Diff vs last scan"]
```

- Verdict and score at the top, with the reasoning behind it
- Grouped & sortable detections (`Severity`, `In game first`, `No instance first`, `Confidence`, `Name`)
- Every finding expands to show its evidence
- Search, severity filters and a timeline of what happened before the scan
- Comparison against the last scan from the same PC
- **Copy Discord Summary** button for tickets
- SHA-256 seal so you can tell if a report was edited afterwards

---

## Install

**Needs:** Windows 10 or 11, 64-bit. Admin is optional but gives much better coverage. Use the **Admin** button in the top bar to relaunch elevated.

### Option A — One-line PowerShell (recommended)

```powershell
$env:MCSCAN_MANIFEST_URL = "https://github.com/kilawhy/ruin-releases/releases/latest/download/release-manifest.json"
irm "https://raw.githubusercontent.com/kilawhy/ruin-releases/main/install-and-run.ps1" | iex
```

Automatically verifies the ZIP SHA-256, installs Microsoft VC++ x64 Redistributable if missing (signature-verified), runs a startup self-test, and launches RUIN.

### Option B — Manual download

1. Download `MCScan-2.0.0-win-x64.zip` and `SHA256SUMS.txt` from [Releases](https://github.com/kilawhy/ruin-releases/releases).
2. Verify the download:
   ```powershell
   Get-FileHash .\MCScan-2.0.0-win-x64.zip -Algorithm SHA256
   ```
   It must match `SHA256SUMS.txt`. If not, don't run it.
3. Extract and run `MCScan.exe`, or run `install-and-run.ps1` for setup and a self-test.
4. Pick a mode, press **START SCAN**.
5. The report opens when it finishes. Reports are saved in `%LOCALAPPDATA%\MCScan\Reports\`.

---

## Privacy

- No files are uploaded. Ever.
- No passwords, tokens or cookies are read. For accounts it only reads public usernames, UUIDs, and public avatars.
- Reports stay on the PC unless you share them.
- Network use is optional: mod hash lookups against official sites and verified rule updates. Only hashes are sent.

---

## Reading results

- A finding is a lead, not a verdict
- Low confidence means look closer, not act
- Several independent signals pointing the same way is what counts
- If Windows blocked a source, the report says so instead of calling it clean
- A clean report means nothing was found, not that nothing exists

**Limits:** RUIN only sees the PC it runs on. It can't read what Windows refuses to expose, and it can't prove intent.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Closes right away | Run `install-and-run.ps1` to see the error |
| Thin report | Run as admin |
| Game didn't close in RUIN Mode | It only closes what it can safely close |
| Antivirus warning | Compare the SHA-256 with `SHA256SUMS.txt` |

---

## Disclaimer

> [!WARNING]
> **Use at your own risk.**
>
> **earlystream**, **str4nge**, and **kilawhy** take **no responsibility** for anything that happens because of RUIN. That includes damage, data loss, system issues, false positives, false negatives, bans, account actions, disputes, or any other outcome of using or misusing the scanner.
>
> RUIN is provided **"as is"**, with no warranty. Any decision made from its output is yours alone.

---

## License

> [!CAUTION]
> **All rights reserved. No reverse engineering. No reuse without permission.**
>
> Copyright © **earlystream**, **str4nge**, and **kilawhy**.
>
> Without written permission from **earlystream**, **str4nge**, or **kilawhy**, you may not:
> - reverse engineer, decompile, disassemble, unpack or dump RUIN, or try to extract its code, rules or logic
> - copy, modify or reuse any part of RUIN in another project, product or service
> - redistribute, resell, mirror or rebrand RUIN
>
> Downloading or running RUIN does not grant any of these rights.
> To ask for permission, contact **earlystream**, **str4nge**, or **kilawhy**.

---

<div align="center">

Made by **earlystream**, **str4nge**, and **kilawhy**

</div>
