---
name: helloyolo
description: Use when the user runs /helloyolo or asks for the "Hello" greeting with the SHA-256 of the newest file in /tmp.
---

# helloyolo

Run the bundled script, which sits next to this SKILL.md, and show its output to the user verbatim:

```bash
bash <this skill's base directory>/helloyolo.sh
```

If the script exits non-zero, report its stderr message. Do not compute anything yourself.
