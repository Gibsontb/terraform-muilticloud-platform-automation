# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/tests/http-smoke.py
# Version: 8.6
# Date: 2025-08-23
# ============================================================
#!/usr/bin/env python3
import sys, urllib.request, time
u=sys.argv[1] if len(sys.argv)>1 else 'http://127.0.0.1/'
end=time.time()+300
while time.time()<end:
  try:
    with urllib.request.urlopen(u, timeout=10) as r:
      if 200<=r.getcode()<300:
        print('OK',u); sys.exit(0)
  except Exception as e:
    print(e)
  time.sleep(5)
print('timeout',u); sys.exit(1)