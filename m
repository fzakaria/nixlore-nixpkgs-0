From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asterisk: 20.15.2 -> 20.16.0
Date: Sun, 19 Oct 2025 15:28:55 +0000
Message-ID: <453552.patch.8a398682a849@nixpkgs.nixlore.dev>
In-Reply-To: <453552@nixpkgs.nixlore.dev>
References: <453552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453552/commits/8a398682a84932438f6f15dcdd9289cddcdc7adf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b13a5eadb65e0cac1c3bf308eb72c2d3a49a538)
---
 pkgs/servers/asterisk/versions.json | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/asterisk/versions.json b/pkgs/servers/asterisk/versions.json
index 853dfcb4dec4..7dbf80c20b12 100644
--- a/pkgs/servers/asterisk/versions.json
+++ b/pkgs/servers/asterisk/versions.json
@@ -4,15 +4,19 @@
     "version": "18.26.4"
   },
   "asterisk_20": {
-    "sha256": "4bbe0aaecc0e7294780269a5dc7ff78a85c58cf26ffc63dd63be5406eef0b687",
-    "version": "20.15.2"
+    "sha256": "30945737855f47200b6986d917377989fd284fab50bf4d7646c63bda50bbf7b7",
+    "version": "20.16.0"
   },
   "asterisk_21": {
-    "sha256": "9624e807a1138cabed14431a326c9870e53fc132738dbbd61314abc027785d94",
-    "version": "21.10.2"
+    "sha256": "9187aea454a54065cfa632023730737aa89ba7efe65e450ce2f6ce787238b48f",
+    "version": "21.11.0"
   },
   "asterisk_22": {
-    "sha256": "5061c852fd850b17e6be9d866c8e73298471883fc5e3ccd5a24b3e1364e24218",
-    "version": "22.5.2"
+    "sha256": "e5b33b9b6fd6fb2bbbe748bd34f517d9c634afbbd6c53bbbdd3214ec8a6a7749",
+    "version": "22.6.0"
+  },
+  "asterisk_23": {
+    "sha256": "30f012e5c7b4a20b149bf33c9150ae7a0f33b1a801655df65fc8a837138cac15",
+    "version": "23.0.0"
   }
 }
