---
title: sqlmap
domain: Web
icon: fas fa-database
description: Overview, common CLI flags, defensive detection, and TODO slots for authorized lab notes.
order: 21
---

[← Back to Cheatsheets](/cheatsheets/)

## Check Version & Help

Display available options and supported database engines:

```text
$ sqlmap --version
$ sqlmap -h
$ sqlmap -hh    # Extended help (all options)
```

## Common Flag Reference

```text
-u <URL>        : Target URL
-r <file>       : Load raw HTTP request from file
--batch         : Non-interactive mode (use default answers)
--dbs           : Enumerate database names
-D <db>         : Specify target database
--tables        : Enumerate tables
-T <table>      : Specify target table
--columns       : Enumerate columns
--dump          : Retrieve table entries
--risk / --level: Adjust test depth (1-3 / 1-5)
```

## Personal Lab Notes

> **TODO:** Add your own authorized lab commands (e.g., TryHackMe *SQLMAP* room notes) here.
{: .prompt-info }

```text
# TODO: Insert your own authorized lab commands here
```

## Defensive Remediation

- **Use parameterized queries (prepared statements)** across every database query — never concatenate raw user input into SQL strings.
- **Apply least privilege** to database accounts (no `root`/`sa`/`FILE` privileges for web app users).
- **Monitor logs & WAF alerts** for automated scanner user-agents (`sqlmap/...`) and repetitive timing/boolean query anomalies.
