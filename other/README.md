## Detect Windows internet usage

### Real-Time Monitoring with Resource Monitor

[1] `Windows Key` + `R`

[2] Type `resmon`

[3] Click on the Network tab

### Historical Data Usage via Settings

[1] Settings (`Win + I`)

[2] `Network & Internet` > `Data usage`

---

You get following error when you want to login on Windows 10:
```text
The trust relationshio between this workstation and the primary domain faild.
```

Solution:

[1] Log in to the affected computer using a local administrator account (not a domain account).

[2] Open PowerShell as Administrator.

[3] Run the repair command. You will be prompted for domain administrator credentials:
```powershell
Test-ComputerSecureChannel -Repair -Credential (Get-Credential)
```

[4] Restart the computer. Domain login should work normally afterward.

---

