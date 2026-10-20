From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] electron_43-bin: 43.8.1 -> 43.8.3
Date: Tue, 20 Oct 2026 17:22:28 +0000
Message-ID: <576479.patch.c5160da8030e@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/c5160da8030ed222174d208e38cad8fdf092925c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.1...v43.8.3
---
 pkgs/development/tools/electron/binary/info.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 57ac209b2e62..561efc45e65c 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -56,14 +56,14 @@
     },
     "43": {
         "hashes": {
-            "aarch64-darwin": "01bb5d8756d220002ed5f8dccfb5a01391c4b919667af7156257cf5252e3e8ae",
-            "aarch64-linux": "9b26d2a0a526ba136d5d6a3b3fa6365c00c982480afff0aac291e2adf1641369",
-            "armv7l-linux": "b16f1c282118e84a09ae11f920c5635650e79d5952ac7ae7e4fa066b569ac6e7",
-            "headers": "1ccbjqf42rlicz3r706mwrkpjcrzcsdzn1xyd81n80fg7khsah4f",
-            "x86_64-darwin": "697d35719491a01d780282276563f9066c03157b070fc8798146201ed1e6a3f1",
-            "x86_64-linux": "7e11ff34c837de9ffcdfad2a73be1905704a6c17eb6baf5763428f20e4975a79"
+            "aarch64-darwin": "08e693ae36cfd230105aabe70c626b1a243c13534a529c35a80c1b87cb8da7b4",
+            "aarch64-linux": "b814ab22abf0bce90fd2fffc1490efc94f388353bcdb2f744950744998fd97b1",
+            "armv7l-linux": "ce65b4ba52dabe1cf8e98933d057cb656b9b9c745ac0e1c859d331bc7a5da1ae",
+            "headers": "1k3idywwl7fxqjxx7i8r5la1h6v4fvmxs4lvfwipxx59vjnmncki",
+            "x86_64-darwin": "3e16ccaed7473a763e1a8cd16e8f17e796229d2a269b9c36bfbb6d93a6ba8443",
+            "x86_64-linux": "73d7d6fe120c998db75834c23c8ce7ce8390607c198b2e167a28acd7937bef22"
         },
-        "version": "43.8.1"
+        "version": "43.8.3"
     },
     "44": {
         "hashes": {
