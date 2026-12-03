mkdir -p src/invoices history
cat > src/invoices/sync.py <<'EOF_X'
import time

from invoices.client import BillingClient
from invoices.store import save


def sync_invoices(account_ids):
    client = BillingClient()
    for account_id in account_ids:
        for invoice in client.list_invoices(account_id):
            save(invoice)
            time.sleep(0.25)
EOF_X
cat > src/invoices/client.py <<'EOF_X'
import requests

from invoices.throttle import Throttle

BASE = "https://billing.example.com"


class BillingClient:
    """Calls the billing provider."""

    def __init__(self):
        self.throttle = Throttle(per_second=4)

    def list_invoices(self, account_id):
        self.throttle.wait()
        return requests.get(f"{BASE}/accounts/{account_id}/invoices").json()
EOF_X
cat > src/invoices/throttle.py <<'EOF_X'
import time


class Throttle:
    """Lets through at most per_second calls each second."""

    def __init__(self, per_second):
        self.gap = 1 / per_second
        self.last = 0.0

    def wait(self):
        pause = self.last + self.gap - time.monotonic()
        if pause > 0:
            time.sleep(pause)
        self.last = time.monotonic()
EOF_X
cat > src/invoices/store.py <<'EOF_X'
from db import invoices


def save(invoice):
    invoices.upsert(invoice["id"], invoice)
EOF_X
cat > history/log.txt <<'EOF_X'
commit c0d2e88f41
Author: Priya Nair <priya@example.com>
Date:   Tue Sep 2 11:05:17 2026 +0100

    Remove the manual sleep now that the client throttles

 src/invoices/client.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

commit 7be91d4a03
Author: Sam Okafor <sam@example.com>
Date:   Wed Aug 19 15:22:40 2026 +0100

    Throttle provider calls in the client, 4 a second

 src/invoices/client.py   |  4 ++++
 src/invoices/throttle.py | 15 +++++++++++++++
 2 files changed, 19 insertions(+)

commit 5e0a9b1c77
Author: Priya Nair <priya@example.com>
Date:   Wed Mar 11 09:48:03 2026 +0000

    Fetch invoices per account instead of one by one

 src/invoices/client.py | 4 ++--
 src/invoices/sync.py   | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

commit a1f3c20b9e
Author: Sam Okafor <sam@example.com>
Date:   Tue Nov 4 17:31:56 2025 +0000

    Wait 250ms between invoice calls: the provider allows 4 requests a second and sent 429s during the month-end run

 src/invoices/sync.py | 2 ++
 1 file changed, 2 insertions(+)
EOF_X
cat > history/a1f3c20b9e.diff <<'EOF_X'
diff --git a/src/invoices/sync.py b/src/invoices/sync.py
--- a/src/invoices/sync.py
+++ b/src/invoices/sync.py
@@ -1,10 +1,12 @@
+import time
+
 from invoices.client import BillingClient
 from invoices.store import save
 
 
 def sync_invoices(invoice_ids):
     client = BillingClient()
     for invoice_id in invoice_ids:
         invoice = client.get_invoice(invoice_id)
         save(invoice)
+        time.sleep(0.25)
EOF_X
cat > history/5e0a9b1c77.diff <<'EOF_X'
diff --git a/src/invoices/client.py b/src/invoices/client.py
--- a/src/invoices/client.py
+++ b/src/invoices/client.py
@@ -8,5 +8,5 @@ class BillingClient:
     """Calls the billing provider. Callers must space out their calls."""
 
-    def get_invoice(self, invoice_id):
-        return requests.get(f"{BASE}/invoices/{invoice_id}").json()
+    def list_invoices(self, account_id):
+        return requests.get(f"{BASE}/accounts/{account_id}/invoices").json()
diff --git a/src/invoices/sync.py b/src/invoices/sync.py
--- a/src/invoices/sync.py
+++ b/src/invoices/sync.py
@@ -5,8 +5,8 @@ from invoices.store import save
 
 
-def sync_invoices(invoice_ids):
+def sync_invoices(account_ids):
     client = BillingClient()
-    for invoice_id in invoice_ids:
-        invoice = client.get_invoice(invoice_id)
-        save(invoice)
-        time.sleep(0.25)
+    for account_id in account_ids:
+        for invoice in client.list_invoices(account_id):
+            save(invoice)
+            time.sleep(0.25)
EOF_X
cat > history/7be91d4a03.diff <<'EOF_X'
diff --git a/src/invoices/client.py b/src/invoices/client.py
--- a/src/invoices/client.py
+++ b/src/invoices/client.py
@@ -1,12 +1,16 @@
 import requests
 
+from invoices.throttle import Throttle
+
 BASE = "https://billing.example.com"
 
 
 class BillingClient:
     """Calls the billing provider. Callers must space out their calls."""
 
+    def __init__(self):
+        self.throttle = Throttle(per_second=4)
+
     def list_invoices(self, account_id):
+        self.throttle.wait()
         return requests.get(f"{BASE}/accounts/{account_id}/invoices").json()
diff --git a/src/invoices/throttle.py b/src/invoices/throttle.py
new file mode 100644
--- /dev/null
+++ b/src/invoices/throttle.py
@@ -0,0 +1,15 @@
+import time
+
+
+class Throttle:
+    """Lets through at most per_second calls each second."""
+
+    def __init__(self, per_second):
+        self.gap = 1 / per_second
+        self.last = 0.0
+
+    def wait(self):
+        pause = self.last + self.gap - time.monotonic()
+        if pause > 0:
+            time.sleep(pause)
+        self.last = time.monotonic()
EOF_X
cat > history/c0d2e88f41.diff <<'EOF_X'
diff --git a/src/invoices/client.py b/src/invoices/client.py
--- a/src/invoices/client.py
+++ b/src/invoices/client.py
@@ -7,7 +7,7 @@ BASE = "https://billing.example.com"
 
 
 class BillingClient:
-    """Calls the billing provider. Callers must space out their calls."""
+    """Calls the billing provider."""
 
     def __init__(self):
         self.throttle = Throttle(per_second=4)
EOF_X
