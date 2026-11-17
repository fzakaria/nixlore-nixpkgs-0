From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charles: 5.2.2 -> 5.2.3
Date: Tue, 17 Nov 2026 14:49:22 +0000
Message-ID: <589543.patch.9c9a862fcf53@nixpkgs.nixlore.dev>
In-Reply-To: <589543@nixpkgs.nixlore.dev>
References: <589543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589543/commits/9c9a862fcf53b74c5625d7a892488bc329098efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/charles/sources.json            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/charles/sources.json b/pkgs/applications/networking/charles/sources.json
index 3690661fcfc2..c6a3cc6538d6 100644
--- a/pkgs/applications/networking/charles/sources.json
+++ b/pkgs/applications/networking/charles/sources.json
@@ -1,22 +1,22 @@
 {
   "charles5": {
-    "version": "5.2.2",
+    "version": "5.2.3",
     "sources": {
       "x86_64-linux": {
-        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2_x86_64.tar.gz",
-        "hash": "sha256-oj6yCojocVHUzia8Hy+D36r8OB+cESUYHfAqMIniUok="
+        "url": "https://www.charlesproxy.com/assets/release/5.2.3/charles-proxy-5.2.3_x86_64.tar.gz",
+        "hash": "sha256-r+IuJxwcc13+8sSnbikaXMtzY0saD344cAmRGKxd6qk="
       },
       "aarch64-linux": {
-        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2_aarch64.tar.gz",
-        "hash": "sha256-d3+s6+p/oRFPKj11opZSNWQjHns5Lm+Zb2zlhLzMc1I="
+        "url": "https://www.charlesproxy.com/assets/release/5.2.3/charles-proxy-5.2.3_aarch64.tar.gz",
+        "hash": "sha256-l4EDigFGbjeNNfgdDSkLqFUkuqDt5am5zBLi/edoXPQ="
       },
       "x86_64-darwin": {
-        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2.dmg",
-        "hash": "sha256-Vg4Qwxuy5oC5udrfD7ZkUCib0itKaLysWhOozOUtnwU="
+        "url": "https://www.charlesproxy.com/assets/release/5.2.3/charles-proxy-5.2.3.dmg",
+        "hash": "sha256-xvCNQNOfyGWw1OSYn4nEKPQ7olsOVATHlDvZgTF/8NI="
       },
       "aarch64-darwin": {
-        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2.dmg",
-        "hash": "sha256-Vg4Qwxuy5oC5udrfD7ZkUCib0itKaLysWhOozOUtnwU="
+        "url": "https://www.charlesproxy.com/assets/release/5.2.3/charles-proxy-5.2.3.dmg",
+        "hash": "sha256-xvCNQNOfyGWw1OSYn4nEKPQ7olsOVATHlDvZgTF/8NI="
       }
     }
   },
