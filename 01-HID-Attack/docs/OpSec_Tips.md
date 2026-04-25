# OpSec Considerations for HID Attacks

When deploying physical implants during engagements, consider these factors:

1.  **Execution Window:** 
    Reduce delays in Arduino scripts to execute instantly upon plugin.
    
2.  **Window Focus:**
    HID attacks rely on the target window being active. 
    *Mitigation:* Use checks or wait for a specific process to start.

3.  **Payload Obfuscation:**
    Clear-text PowerShell commands are flagged immediately. Always use obfuscation or memory-only execution.
