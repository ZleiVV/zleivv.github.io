---
title: Hydra
domain: Network
icon: fas fa-user-lock
description: Overview, common flags, and defensive detection for credential-auditing hygiene.
order: 20
---

[← Back to Cheatsheets](/cheatsheets/)

## Help & Supported Protocols

Check installed version and supported service modules:

```text
$ hydra -h
Hydra v9.x ...
Supported services: ftp, http-get, http-post-form, ssh, smb, ...
```

## Key Flag Reference

```text
-l <user>     : Single username
-L <file>     : Username list
-p <pass>     : Single password
-P <file>     : Password wordlist
-t <tasks>    : Number of parallel connections (default: 16)
-s <port>     : Non-standard service port
-vV           : Verbose output showing each attempt
-f            : Exit after the first valid pair found
```

## Defensive Remediation

- **Rate limiting & account lockout**: Throttle repeated failed login attempts with `fail2ban`, WAF rules, or reverse-proxy rate limits.
- **Strong unique passwords & MFA**: Eliminate default/weak passwords (`admin:admin`, `rockyou.txt` entries).
- **SSH hardening**: Disable password authentication (`PasswordAuthentication no`) in favor of SSH keys.
- **Monitoring**: Alert on spikes in `401 Unauthorized` HTTP responses or repeated `Failed password` entries in `/var/log/auth.log`.
