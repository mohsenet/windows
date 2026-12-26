
Change time
```powershell
Set-Date -Date "12:54:24"
```

Recommended Approach for Domain Environments
```powershell
# Force resynchronization with the domain time source
w32tm /resync
```

---

Enable execute powershell
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
```

Who user login on this COMPUTER_NAME
```powershell
quser /server:COMPUTER_NAME.abc.com

```
